#!/usr/bin/env bash
# Aplica as configurações deste repositório no Asterisk.
# Faz backup da configuração atual antes de sobrescrever.
# Uso: sudo ./scripts/aplicar-config-asterisk.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DESTINO="/etc/asterisk"
BACKUP="/var/backups/asterisk-antes-$(date +%Y%m%d-%H%M%S).tar.gz"

if [[ $EUID -ne 0 ]]; then
  echo "Execute como root (sudo)." >&2
  exit 1
fi

echo ">> Backup da configuração atual em $BACKUP"
tar -czf "$BACKUP" -C / etc/asterisk

for arquivo in pjsip.conf extensions.conf queues.conf; do
  echo ">> Copiando $arquivo"
  install -o asterisk -g asterisk -m 640 "$REPO_DIR/asterisk/$arquivo" "$DESTINO/$arquivo"
done

if grep -q "password=TROQUE_ESTA_SENHA" "$DESTINO/pjsip.conf"; then
  echo "!! ATENÇÃO: troque as senhas de exemplo em $DESTINO/pjsip.conf antes de usar."
fi

echo ">> Criando pasta de áudios da URA"
install -d -o asterisk -g asterisk /var/lib/asterisk/sounds/custom

echo ">> Recarregando o Asterisk"
asterisk -rx "core reload"

echo ">> Ramais registrados:"
asterisk -rx "pjsip show endpoints"
