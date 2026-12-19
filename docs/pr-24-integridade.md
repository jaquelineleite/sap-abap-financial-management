# Integridade e performance — PR 24
## Alterações
A03: lv_total antes packed LENGTH 8, agora LENGTH 9 com duas casas. Para valor positivo até 9.999.999.999.999,99 e taxa até 100%, o total pode dobrar; o campo maior acomoda esse resultado. Tarifa permanece LENGTH 8. Validar aritmética e arredondamento no SAP.
A05: adicionada TESTA00004 ativa para TESTC00002 inativo, preservando três contas anteriores. Trata-se de divergência intencional para teste, não regra de produção. Simulação informa quatro contas.
## Revisão de dados
Chaves primárias MANDT+ID nas duas tabelas. Não há metadado de chave estrangeira observado; relação validada na carga, não garantida para todos os escritores. Não adicionar FK sem verificar DDIC e objetivo de testar órfãos. SELECT SINGLE usa chaves; SELECT em LOOP na carga de 2 clientes e 4 contas é limitado, mas não escala. Para carga grande, selecionar chaves em lote, usar tabela HASHED e comparar ST05/SAT. Não inventar métricas. JOINs dos relatórios projetam colunas explícitas. Índices adicionais dependem de plano de execução e volume.
## Concorrência
Consulta seguida de INSERT não é atômica; chave primária impede duplicidade física, mas corrida pode provocar rollback. Reexecução sequencial não sobrescreve registros existentes; não garante convergência de conteúdo. Para produção, definir objeto de bloqueio e política de conflito; não implementar lock fictício sem DDIC e SAP. Manter COMMIT único e ROLLBACK em falhas.
## Cenários previstos, não executados
| ID | Given | When | Then |
|---|---|---|---|
| INT01 | valor 100, taxa 2,5 | calcular | tarifa 2,50, total 102,50 |
| INT02 | valor máximo, taxa 100 | calcular | total 19.999.999.999.999,98 sem overflow de destino |
| INT03 | taxa 101 | calcular | rejeição |
| INT04 | tabelas vazias, usuário autorizado | gravar | 2 clientes, 4 contas |
| INT05 | massa carregada | conciliar | TESTA00004 identificada |
| INT06 | mesma massa | repetir carga | nenhuma duplicação ou sobrescrita |
| INT07 | duas sessões simultâneas | gravar | sem duplicidade física; registrar conflito e rollback |
## Evidência
CI estático pendente. SAP Unit, ST05, SAT, SQL Monitor e testes concorrentes não executados. A04 e A11 permanecem riscos residuais documentados, não correções concluídas.
