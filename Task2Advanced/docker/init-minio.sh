set -euo pipefail

MC="/usr/bin/mc"
S3_ALIAS="minio"
S3_ENDPOINT="http://minio:9000"
BUCKET="${MINIO_BUCKET:-tf-state}"

$MC alias set "$S3_ALIAS" "$S3_ENDPOINT" "$MINIO_ROOT_USER" "$MINIO_ROOT_PASSWORD"
if ! $MC ls "$S3_ALIAS/$BUCKET" >/dev/null 2>&1; then
  $MC mb "$S3_ALIAS/$BUCKET"
fi
$MC anonymous set none "$S3_ALIAS/$BUCKET"
echo "MinIO bucket '$BUCKET' is ready."
