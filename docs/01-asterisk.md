# Etapa 1: Telefonia IP com Asterisk ✅

**Objetivo:** PABX IP com 3 ramais, URA com menu de opções e fila de atendimento, como em um call center.

**Resultado:** Asterisk 22 LTS compilado a partir do código-fonte em Debian 12, com ramais registrados em softphones no PC e no celular, URA com gravação própria e fila de atendimento funcionando.

## Ambiente

| Item | Detalhe |
|---|---|
| Hipervisor | VirtualBox, placa de rede em modo Bridge |
| Sistema | Debian 12 |
| PBX | Asterisk 22.12.0 (LTS), compilado do código-fonte |
| Protocolo | SIP via PJSIP, UDP 5060 |
| Softphones | MicroSIP no Windows (ramal 1001) e Zoiper no celular (ramal 1002) |

## 1. Instalação a partir do código-fonte

O Debian 12 não traz o Asterisk nos repositórios oficiais, então ele foi compilado:

```bash
apt install -y wget build-essential libedit-dev uuid-dev libjansson-dev \
  libxml2-dev libsqlite3-dev libssl-dev libncurses-dev pkg-config
cd /usr/src
wget https://downloads.asterisk.org/pub/telephony/asterisk/asterisk-22-current.tar.gz
tar xzf asterisk-22-current.tar.gz
cd asterisk-22.*/
./configure
make -j2
make install && make samples && make config && ldconfig
```

Execução com usuário próprio, sem root:

```bash
groupadd asterisk
useradd -r -d /var/lib/asterisk -g asterisk asterisk
chown -R asterisk:asterisk /etc/asterisk /var/lib/asterisk /var/log/asterisk /var/spool/asterisk /usr/lib/asterisk
# descomentar AST_USER/AST_GROUP em /etc/default/asterisk
# descomentar runuser/rungroup em /etc/asterisk/asterisk.conf
systemctl enable asterisk
systemctl start asterisk
```

![Versão e módulo PJSIP](img/01-asterisk-versao.png)

## 2. Ramais, URA e fila

| Arquivo | Conteúdo |
|---|---|
| [`pjsip.conf`](../asterisk/pjsip.conf) | ramais 1001 e 1002 (Suporte) e 1003 (Financeiro), com modelos reutilizáveis |
| [`extensions.conf`](../asterisk/extensions.conf) | plano de discagem: ramais, eco (600), URA (9000), gravação da URA (\*77) |
| [`queues.conf`](../asterisk/queues.conf) | fila `suporte` com estratégia ringall |

Aplicação com backup automático da configuração anterior:

```bash
bash scripts/aplicar-config-asterisk.sh
```

![Ramais configurados](img/02-ramais-configurados.png)

## 3. Softphones

| Campo | Valor |
|---|---|
| Servidor / domínio | IP da VM |
| Usuário / login | número do ramal |
| Transporte | UDP, porta 5060 |

![Configuração da conta no MicroSIP](img/03a-microsip-config-conta.png)

![MicroSIP registrado](img/03-microsip-online.png)

## 4. Testes realizados

| Teste | Como | Resultado |
|---|---|---|
| Registro | `pjsip show endpoints` | ✅ 1001 e 1002 registrados |
| Eco | ramal 1001 disca 600 | ✅ áudio nos dois sentidos |
| Ligação interna | 1001 liga para 1002 | ✅ áudio nos dois sentidos |
| Gravação da URA | 1001 disca \*77 | ✅ mensagem gravada |
| URA | 1002 disca 9000 | ✅ mensagem reproduzida |
| Fila | opção 1 da URA | ✅ chamada entregue ao 1001 |

Caminho da chamada no console (`asterisk -rvvv`), teste de eco:

![Teste de eco no console](img/04-teste-eco-console.png)

Chamada do 1002 passando pela URA e entregue ao 1001 pela fila do Suporte:

![Chamada recebida pela fila](img/06-fila-chamada-recebida.png)

## Problemas encontrados e soluções

| Problema | Causa | Solução |
|---|---|---|
| `configure: error: Please install the 'libedit' development package` | dependência de compilação ausente | instalar `libedit-dev` e demais bibliotecas `-dev` |
| `make` falhando com `makeopts: Arquivo ou diretório inexistente` | consequência do `configure` que falhou | rodar o `./configure` até o fim antes do `make` |
| `Unable to connect to remote asterisk` após `systemctl enable --now` | o Asterisk usa script SysV, e o `--now` não iniciou o serviço | `systemctl start asterisk` |

## O que aprendi

_(Escreva com suas palavras. Sugestão de tópicos: compilar a partir do código-fonte e resolver dependências; diferença entre o serviço SysV e o systemd; como o PJSIP separa endpoint, auth e aor; como acompanhar uma chamada no console.)_

## Próximos passos

- Configurar o ramal 1003 e testar a opção 2 da URA (Financeiro)
- Mover o Asterisk para a rede de voz atrás do pfSense ([Etapa 2](02-pfsense.md))
