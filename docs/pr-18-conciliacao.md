# Etapa 17 — Conciliação cadastral (PR #18)

## Problema e solução
Uma conta ativa vinculada a cliente inativo é uma divergência candidata à investigação. A regra é uma hipótese didática, não política bancária validada. O relatório ZFIN_CONCILIACAO usa INNER JOIN e filtros no banco, lista os identificadores e estados e totaliza os resultados. Contas órfãs já são tratadas no PR #05; não duplicamos essa consulta.

## Decisões e boas práticas
Leitura apenas, projeção explícita, filtro no banco, ordenação determinística e total derivado da mesma tabela interna. Não altera cadastro nem bloqueia contas. O modelo atual não possui valores monetários ou lançamentos; portanto esta etapa é conciliação cadastral, não conciliação contábil de saldos. Antes de uso real, validar a regra e autorizações.

## Cenários planejados
| ID | Conta | Cliente | Esperado |
|---|---|---|---|
| CON-01 | A | I | Listar divergência |
| CON-02 | A | A | Não listar |
| CON-03 | I | I | Não listar |
| CON-04 | I | A | Não listar |
| CON-05 | A | Ausente | Não listar neste relatório; consultar PR #05 |
| CON-06 | Sem registros | — | Total zero |
| CON-07 | Duas contas A | Mesmo cliente I | Duas linhas, total dois |

## Evidências
Código e metadados versionados. CI estático pendente; execução SAP, massa e resultados observados não disponíveis. Não há tratamento específico de exceção SQL neste relatório; uma falha técnica não deve ser interpretada como total zero.

## Entrevista Tech Lead
**Por que INNER JOIN?** A regra exige cliente existente e inativo; órfãos pertencem a outra consulta.
**Por que filtrar no banco?** Reduz transferência de dados e evita filtragem redundante em ABAP.
**Como validar o total?** Comparar número de linhas retornadas com massa controlada.
**É conciliação financeira completa?** Não, faltam lançamentos e valores. É uma etapa de qualidade cadastral.
