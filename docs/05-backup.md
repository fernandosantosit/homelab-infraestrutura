# Etapa 5: Backup e teste de restauração

**Objetivo:** ter backups automáticos e provar que eles funcionam, restaurando de verdade.

## Passo a passo

1. Copiar o script `scripts/backup-asterisk.sh` para o PBX e agendar no cron:
   ```bash
   sudo cp scripts/backup-asterisk.sh /usr/local/bin/
   sudo crontab -e
   # adicionar a linha:
   0 2 * * * /usr/local/bin/backup-asterisk.sh
   ```
2. Exportar as VMs periodicamente no VirtualBox (Arquivo > Exportar Appliance) ou usar snapshots antes de cada mudança.
3. **Teste de restauração do Asterisk:**
   - apagar `/etc/asterisk/extensions.conf`
   - confirmar que a URA parou de funcionar
   - restaurar: `sudo tar -xzf /var/backups/asterisk/asterisk-AAAAMMDD-HHMMSS.tar.gz -C /`
   - recarregar (`asterisk -rx "core reload"`) e confirmar que a URA voltou
4. Anotar o tempo total da restauração.

## Prints para salvar

- [ ] Lista de backups gerados em `/var/backups/asterisk`
- [ ] URA funcionando depois da restauração

## Resultado

Tempo de restauração: _(preencher, por exemplo "4 minutos")_

## O que aprendi

_(preencher)_
