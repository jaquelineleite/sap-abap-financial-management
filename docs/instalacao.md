# Instalação local — sem SAP

## Pré-requisitos
Git (https://git-scm.com/downloads), Node.js LTS com npm (https://nodejs.org/), Python 3 (https://www.python.org/downloads/) e opcionalmente VS Code (https://code.visualstudio.com/). Instale pelos sites oficiais, reabra o terminal. Extensão opcional: ABAP pelo Marketplace, conferir publicador e permissões. A versão do linter é a mesma do CI: 2.115.5.

## Windows PowerShell
```powershell
git --version
node --version
npm.cmd --version
py -3 --version
git clone https://github.com/jaquelineleite/sap-abap-financial-management.git
cd sap-abap-financial-management
py -3 -m json.tool .abaplint.json
py -3 scripts/validar_objetos.py
npx.cmd --yes @abaplint/cli@2.115.5 .abaplint.json
```

## Linux e macOS
```bash
git --version
node --version
npm --version
python3 --version
git clone https://github.com/jaquelineleite/sap-abap-financial-management.git
cd sap-abap-financial-management
python3 -m json.tool .abaplint.json
python3 scripts/validar_objetos.py
npx --yes @abaplint/cli@2.115.5 .abaplint.json
```

Execute a partir da raiz; acesso à rede é necessário para npm e dependências Git. Em repositório privado, use autenticação autorizada pelo Git Credential Manager ou SSH, nunca token na URL. Abra a pasta no VS Code se instalado. Consulte https://github.com/jaquelineleite/sap-abap-financial-management/actions para comparar CI e SHA (git rev-parse HEAD).

## SAP clássico
Em sistema de desenvolvimento autorizado, siga https://docs.abapgit.org/user-guide/getting-started/install.html para instalar abapGit conforme release e política local. Crie pacote de laboratório autorizado, configure repositório online com URL e branch main, revise objetos e conflitos antes do pull. O arquivo .abapgit.xml aponta /src/ e usa PREFIX, idioma mestre E alinhado aos metadados DDIC observados. Verifique ativação de domínios, elementos, tabelas, grupo de funções, classes e programas; não sobrescreva objetos existentes. Importação e ativação ainda não verificadas. Não execute carga em produção. Consulte docs/ambiente-sap.md.

## Erros comuns
- Comando ausente: instalar ferramenta e revisar PATH.
- PowerShell bloqueia npm.ps1: usar npm.cmd/npx.cmd, sem alterar política global.
- Clone negado: verificar permissão e autenticação.
- Dependências não baixam: verificar rede/proxy autorizado, sem desativar TLS.
- Linter falha: corrigir erro apontado, não desativar regra.
- Objeto SAP não ativa: verificar release, dependências e log de ativação; não declarar sucesso.

## Evidências
Comandos alinhados ao workflow existente, não executados nesta máquina Windows/Linux/macOS. CI verifica XML e sintaxe ABAP, não execução SAP. Sem SAP não é possível executar reports, ALV, FM, BAPI, Debug, ATC ou ABAP Unit deste projeto.
