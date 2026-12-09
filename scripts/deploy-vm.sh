#!/usr/bin/env bash
set -euo pipefail

IMAGE_SHA="$1"
STORAGE_ACCOUNT="$2"
STORAGE_CONTAINER="$3"

APP_DIR="/opt/deploylog-devops"
ARCHIVE="deploylog-${IMAGE_SHA}.tar.gz"

mkdir -p "$APP_DIR"
cd "$APP_DIR"

echo "Authenticating VM managed identity..."
az login --identity --output none

echo "Downloading deployment configuration..."
az storage blob download \
  --account-name "$STORAGE_ACCOUNT" \
  --container-name "$STORAGE_CONTAINER" \
  --name "docker-compose.deploy.yml" \
  --file docker-compose.deploy.yml \
  --auth-mode login \
  --overwrite true \
  --output none

echo "Downloading image archive..."
az storage blob download \
  --account-name "$STORAGE_ACCOUNT" \
  --container-name "$STORAGE_CONTAINER" \
  --name "$ARCHIVE" \
  --file "$ARCHIVE" \
  --auth-mode login \
  --overwrite true \
  --output none

az storage blob download \
  --account-name "$STORAGE_ACCOUNT" \
  --container-name "$STORAGE_CONTAINER" \
  --name "${ARCHIVE}.sha256" \
  --file "${ARCHIVE}.sha256" \
  --auth-mode login \
  --overwrite true \
  --output none

echo "Verifying image checksum..."
sha256sum -c "${ARCHIVE}.sha256"

echo "Loading Docker image..."
docker load -i "$ARCHIVE"

if [ ! -f .env ]; then
  echo "Creating initial application environment..."
  DB_PASSWORD=$(openssl rand -hex 32)
  DJANGO_SECRET_KEY=$(python3 -c 'import secrets; print(secrets.token_urlsafe(50))')

  umask 077
  cat > .env <<ENV
DJANGO_SECRET_KEY=${DJANGO_SECRET_KEY}
DJANGO_DEBUG=false
DJANGO_ALLOWED_HOSTS=localhost,127.0.0.1
DB_NAME=deployment_logs
DB_USER=deploylog
DB_PASSWORD=${DB_PASSWORD}
DB_HOST=db
DB_PORT=5432
DEPLOYLOG_IMAGE=deploylog:${IMAGE_SHA}
ENV
  chmod 600 .env
fi

if grep -q '^DEPLOYLOG_IMAGE=' .env; then
  sed -i "s|^DEPLOYLOG_IMAGE=.*|DEPLOYLOG_IMAGE=deploylog:${IMAGE_SHA}|" .env
else
  echo "DEPLOYLOG_IMAGE=deploylog:${IMAGE_SHA}" >> .env
fi

echo "Starting database..."
docker compose -f docker-compose.deploy.yml up -d --wait db

echo "Applying database migrations..."
docker compose -f docker-compose.deploy.yml run --rm web python manage.py migrate --noinput

echo "Deploying application..."
docker compose -f docker-compose.deploy.yml up -d --wait

echo "Checking application health..."
curl --fail --silent http://127.0.0.1:8003/health/

echo
echo "Deployment successful: ${IMAGE_SHA}"
