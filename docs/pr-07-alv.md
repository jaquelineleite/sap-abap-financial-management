# PR 07 — ABAP List Viewer

Relatório ZFIN_ALV usa CL_SALV_TABLE em SAP clássico para exibir contas fictícias com cliente cadastrado. Filtro A/I, colunas otimizadas, funções padrão SALV e tratamento CX_SALV_MSG. Somente leitura.

## Aceitação planejada
- A: duas contas na massa isolada do PR 04.
- I: uma conta.
- X: mensagem de status inválido.
- Sem registros: mensagem sem abrir ALV.
- Ordenar e filtrar colunas na interface.
- Conferir exportação quando disponível no SAP GUI.
- Conferir tratamento de erro SALV em ambiente controlado.

A disponibilidade das funções depende do ambiente SAP GUI. Não há edição de células nem autorização de negócio. A classe padrão SAP requer ambiente clássico; análise estática local não comprova compatibilidade ou execução. Nenhum cenário executado em SAP.
