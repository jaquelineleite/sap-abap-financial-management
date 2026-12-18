# PR 04 — Massa fictícia

Programa ZFIN_MASSA para laboratório ABAP clássico, exclusivamente em mandante de desenvolvimento autorizado. Simulação por padrão; marcar P_GRAVA explicitamente apenas em ambiente descartável. Não usar produção.

Dois clientes TESTC00001/2 e três contas TESTA00001/2/3. Estados A/I. As duas primeiras contas pertencem ao primeiro cliente, a terceira ao segundo. Não sobrescreve registros existentes. Em erro SQL, reverte a unidade de trabalho.

## Aceitação planejada
| Cenário | Resultado esperado |
|---|---|
| Simulação | Nenhuma escrita |
| Primeira gravação em mandante vazio | 2 clientes e 3 contas |
| Reexecução sequencial | Nenhuma duplicação |
| Falha de inserção | Rollback |
| Cliente ausente antes da inserção de conta | Rejeição e rollback |

Limitações: IDs reservados ao laboratório; registros preexistentes com mesmos IDs são preservados, não reconciliados. Não garante idempotência concorrente nem valida divergência de conteúdo. Não há exclusão automática. Cenários negativos exigem preparação controlada do ambiente; não são testes automatizados. Nenhuma execução SAP confirmada.
