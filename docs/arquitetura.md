# Arquitetura inicial

## Objetivo
Laboratório educacional de desenvolvimento SAP ABAP para gestão financeira, com dados **fictícios**. Não representa sistema bancário real nem integração com clientes.

## Componentes planejados
1. **Dicionário ABAP:** tabelas Z de clientes, contas e lançamentos (a definir conforme ambiente).
2. **Acesso a dados:** Open SQL e relatórios de consulta.
3. **Regras de negócio:** validação e conciliação de lançamentos.
4. **Interface de relatório:** ALV, se suportado pelo sistema SAP disponível.
5. **Integrações:** uso controlado de Function Modules e BAPIs liberadas no ambiente.
6. **Qualidade:** ABAP Unit, verificações estáticas e evidências.

## Decisões arquiteturais
- Cada PR adiciona uma responsabilidade clara, com especificação e testes.
- Não inserir segredos, dados pessoais nem conexões de produção.
- ABAP clássico e ABAP Cloud têm conjuntos de APIs diferentes. Não considerar compatibilidade sem verificar release e ambiente.
- Dependências de BAPIs e Function Modules serão escolhidas somente após acesso ao sistema.
- CDS Views e ABAP OO são melhorias planejadas, não funcionalidades implementadas.

## Fluxo de desenvolvimento
Issue/especificação → branch → implementação → análise estática → testes no SAP → evidências → revisão → merge.

## Convenções
- Objetos customizados em namespace Z, quando permitido.
- Nomes descritivos e mensagens compreensíveis.
- Não registrar evidência fictícia como execução real.
