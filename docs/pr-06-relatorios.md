# PR 06 — Relatório clássico

ZFIN_RELATORIO apresenta contas com cliente cadastrado, seleção por intervalo de clientes, opção de contas ativas, cabeçalho de página e total de registros. Usa eventos TOP-OF-PAGE, START-OF-SELECTION e END-OF-SELECTION. O filtro de ativos se refere à conta, não ao cliente. Contas órfãs são excluídas; sua investigação permanece no PR 05.

## Aceitação planejada
Em mandante isolado com somente a massa do PR 04:
| Cenário | Esperado |
|---|---|
| Filtros padrão | 2 contas ativas |
| Desmarcar ativos | 3 contas |
| Cliente TESTC00001 | 2 contas |
| Cliente TESTC00002, ativos | 0 contas |
| Cliente TESTC00002, todos | 1 conta |
| Cliente inexistente | Mensagem sem registros e total 0 |
| Intervalo TESTC00001 a TESTC00002, todos | 3 contas |
| Exclusão de TESTC00001, todos | 1 conta |

Verificar alinhamento de colunas e repetição de cabeçalho em múltiplas páginas no SAP GUI. Sem gravação. Sem autorização de negócio ou paginação de consulta; apenas laboratório. Nenhuma execução SAP confirmada. ALV será tratado no PR 07.
