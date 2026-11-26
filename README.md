# Homelab de Infraestrutura

Laboratório pessoal que reproduz, em escala pequena, a infraestrutura de uma empresa: telefonia IP, firewall com redes segmentadas, domínio Active Directory, monitoramento e backup. Tudo roda em máquinas virtuais no VirtualBox.

O objetivo é praticar e documentar administração de servidores, redes e VoIP, com base na minha experiência em ambientes com mais de 50 servidores e 1.000 estações.

## Topologia (planejada)

Na Etapa 1 o PBX roda em rede Bridge, direto na rede de casa. A partir da Etapa 2 ele passa para a rede de voz atrás do pfSense.

```mermaid
flowchart TB
    NET((Internet<br/>NAT do VirtualBox)) --- PF[pfSense<br/>firewall e roteador]
    PF --- S[Rede servidores<br/>10.10.10.0/24]
    PF --- U[Rede usuarios<br/>10.10.20.0/24]
    PF --- V[Rede voz<br/>10.10.30.0/24]
    S --- AD[Windows Server<br/>AD, DNS, DHCP]
    S --- ZBX[Debian<br/>Zabbix]
    U --- CLI[Windows 11<br/>cliente do domínio]
    V --- AST[Debian<br/>Asterisk PBX]
```

| VM | Sistema | Rede | IP | RAM |
|---|---|---|---|---|
| pfSense | pfSense CE | todas | .1 em cada rede | 1 GB |
| PBX | Debian 12 + Asterisk 22 | voz | 10.10.30.10 | 1 GB |
| DC01 | Windows Server | servidores | 10.10.10.10 | 3 GB |
| ZBX01 | Debian + Zabbix | servidores | 10.10.10.20 | 2 GB |
| CLIENTE01 | Windows 11 | usuarios | DHCP | 3 GB |

## Etapas

| # | Etapa | Status | Documentação |
|---|---|---|---|
| 1 | Telefonia IP com Asterisk: ramais, URA e fila | ✅ concluído | [docs/01-asterisk.md](docs/01-asterisk.md) |
| 2 | Firewall pfSense e segmentação de rede | ⬜ planejado | [docs/02-pfsense.md](docs/02-pfsense.md) |
| 3 | Active Directory, DNS, DHCP e GPO | ⬜ planejado | [docs/03-active-directory.md](docs/03-active-directory.md) |
| 4 | Monitoramento com Zabbix | ⬜ planejado | [docs/04-zabbix.md](docs/04-zabbix.md) |
| 5 | Backup e teste de restauração | ⬜ planejado | [docs/05-backup.md](docs/05-backup.md) |

Atualize o status (🟡 em andamento, ✅ concluído) conforme cada etapa for finalizada.

## Estrutura do repositório

```
homelab-infra/
├── asterisk/          # configurações do PBX (pjsip, dialplan, filas)
├── scripts/           # scripts de aplicação e backup
└── docs/              # passo a passo de cada etapa
    └── img/           # prints de tela
```

## Tecnologias

VirtualBox · Debian · Asterisk · PJSIP · pfSense · Windows Server · Active Directory · GPO · Zabbix · Bash

## Segurança

Os arquivos de configuração usam senhas de exemplo (`TROQUE_ESTA_SENHA`). Senhas reais nunca são enviadas para este repositório.
