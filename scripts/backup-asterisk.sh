#!/usr/bin/env bash
# Backup diário das configurações e áudios do Asterisk.
# Mantém os últimos 7 backups.
# Agendar no cron (todo dia às 2h):
#   0 2 * * * /opt/homelab-infra/scripts/backup-asterisk.sh

set -euo pipefail

PASTA="/var/backups/asterisk"
ARQUIVO="$PASTA/asterisk-$(date +%Y%m%d-%H%M%S).tar.gz"
MANTER=7

mkdir -p "$PASTA"
tar -czf "$ARQUIVO" -C / etc/asterisk var/lib/asterisk/sounds/custom

# apaga os mais antigos, mantendo os $MANTER mais recentes
ls -1t "$PASTA"/asterisk-*.tar.gz | tail -n +$((MANTER + 1)) | xargs -r rm --

echo "Backup criado: $ARQUIVO ($(du -h "$ARQUIVO" | cut -f1))"
