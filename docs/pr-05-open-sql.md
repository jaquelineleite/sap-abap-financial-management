# PR 05 — Open SQL

Relatório de leitura ZFIN_CONSULTA: filtro de status da conta, INNER JOIN para contas com cliente, agregação global por status e LEFT OUTER JOIN para detectar contas órfãs. Usa parâmetros vinculados e seleção explícita de colunas. O tratamento padrão de mandante do Open SQL é mantido.

## Aceitação planejada
Em mandante isolado com somente a massa do PR 04:
| Cenário | Resultado esperado |
|---|---|
| Status A | TESTA00001 e TESTA00002 |
| Status I | TESTA00003 |
| Status X | Mensagem de entrada inválida |
| Agregação | A=2, I=1, independentemente do filtro |
| Sem órfãs | Nenhuma divergência |
| Conta órfã criada em ambiente descartável | Aparece na seção de divergências, não no INNER JOIN |
| Tabelas vazias | Nenhum registro, nenhuma divergência |

Não há gravação. Consultas globais são adequadas à pequena massa do laboratório; paginação, autorização de negócio e otimização para grandes volumes não estão implementadas. Não usar dados reais. Cenários planejados, não executados em SAP.
