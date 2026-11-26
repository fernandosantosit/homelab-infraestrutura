# Etapa 2: Firewall pfSense e segmentação de rede

**Objetivo:** separar o laboratório em 3 redes (servidores, usuários e voz), com o pfSense roteando e filtrando o tráfego entre elas.

## Placas de rede da VM pfSense no VirtualBox

| Adaptador | Modo | Função | Rede no pfSense |
|---|---|---|---|
| 1 | NAT | WAN (internet) | DHCP |
| 2 | Rede interna `servidores` | LAN | 10.10.10.1/24 |
| 3 | Rede interna `usuarios` | OPT1 | 10.10.20.1/24 |
| 4 | Rede interna `voz` | OPT2 | 10.10.30.1/24 |

## Passo a passo

1. Criar a VM (FreeBSD 64-bit, 1 GB de RAM, disco de 16 GB) com os 4 adaptadores acima.
2. Instalar o pfSense CE e atribuir as interfaces no console.
3. Pela interface web (a partir de uma VM na rede `servidores`), configurar os IPs e o DHCP das redes `usuarios` e `voz`.
4. Criar as regras de firewall:
   - `usuarios` acessa `servidores` apenas nas portas de AD/DNS (53, 88, 389, 445) e acessa a internet
   - `voz` acessa apenas a si mesma e a internet; SIP (5060/UDP) e RTP (10000-20000/UDP) liberados para `usuarios`
   - `servidores` acessa tudo, para gerência e monitoramento
5. Mover a VM do Asterisk para a rede `voz`, com IP fixo 10.10.30.10.

## Extra: VLANs com tag (802.1Q)

Em vez de 3 redes internas, usar uma única rede interna e criar VLANs 10, 20 e 30 no pfSense (Interfaces > Assignments > VLANs). É a mesma lógica de uma porta trunk em um switch.

## Prints para salvar

- [ ] Dashboard do pfSense com as interfaces
- [ ] Regras de firewall de cada rede
- [ ] Teste de bloqueio: ping de `usuarios` para `voz` negado

## O que aprendi

_(preencher)_
