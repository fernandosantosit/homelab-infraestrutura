# Etapa 4: Monitoramento com Zabbix

**Objetivo:** monitorar todas as VMs, com alerta quando um serviço cair.

## Passo a passo

1. Criar a VM ZBX01 (Debian, 2 GB de RAM) na rede `servidores`, com IP fixo 10.10.10.20.
2. Instalar o Zabbix Server, o frontend e o banco de dados, seguindo o guia oficial em zabbix.com/download para a versão do Debian.
3. Instalar o Zabbix Agent no PBX (Debian) e no DC01 (Windows).
4. Adicionar os hosts com os templates:
   - `Linux by Zabbix agent` no PBX
   - `Windows by Zabbix agent` no DC01
   - `pfSense by SNMP` no pfSense (ativar o SNMP no pfSense antes)
5. Criar um item que verifica a porta 5060 do Asterisk e um trigger para quando ela não responder.
6. Configurar o envio de alertas (por exemplo, Telegram ou e-mail).
7. Testar: parar o Asterisk (`systemctl stop asterisk`) e confirmar que o alerta chega.

## Prints para salvar

- [ ] Lista de hosts com status verde
- [ ] Gráfico de CPU e memória de uma VM
- [ ] Alerta disparado ao parar o Asterisk

## O que aprendi

_(preencher)_
