# Etapa 3: Active Directory, DNS, DHCP e GPO

**Objetivo:** domínio `lab.local` com usuários organizados por setor e políticas aplicadas por GPO.

## Passo a passo

1. Criar a VM DC01 (Windows Server em versão de avaliação, 3 GB de RAM) na rede `servidores`, com IP fixo 10.10.10.10.
2. Instalar as funções AD DS e DNS e promover a controlador de domínio `lab.local`.
3. Criar as unidades organizacionais: `Suporte`, `Financeiro` e `Computadores`.
4. Criar usuários de teste em cada unidade organizacional (pode ser via PowerShell, ver abaixo).
5. Criar as GPOs:
   - política de senha (mínimo de 10 caracteres, bloqueio após 5 tentativas)
   - mapeamento de unidade de rede para o setor Financeiro
   - papel de parede padrão
6. Colocar a VM CLIENTE01 (rede `usuarios`) no domínio e validar com `gpresult /r`.

## Criação de usuários via PowerShell

```powershell
$senha = Read-Host -AsSecureString "Senha inicial"
New-ADUser -Name "Ana Souza" -SamAccountName "ana.souza" `
  -Path "OU=Financeiro,DC=lab,DC=local" -AccountPassword $senha `
  -ChangePasswordAtLogon $true -Enabled $true
```

## Prints para salvar

- [ ] Estrutura de unidades organizacionais no "Usuários e Computadores do Active Directory"
- [ ] GPOs no Gerenciamento de Política de Grupo
- [ ] `gpresult /r` no cliente

## O que aprendi

_(preencher)_
