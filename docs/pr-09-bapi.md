# PR 09 — BAPI de consulta

ZFIN_BAPI_EMPRESA demonstra integração síncrona de leitura com BAPI_COMPANYCODE_GETDETAIL. A empresa (BUKRS) é informada pelo operador, sem valor real predefinido. A interface clássica esperada utiliza BAPI0002_2 e BAPIRETURN (não BAPIRET2). Conferir assinatura e disponibilidade no SE37 antes da ativação, pois o ambiente não foi disponibilizado.

O programa trata SY-SUBRC, mensagens E/A/X, aviso W e retorno vazio. Não exibe detalhes cadastrais nem mensagens brutas, não realiza RFC remoto, gravação ou COMMIT. Usar somente empresa de teste autorizada.

## Aceitação planejada
- Empresa fictícia existente: detalhes recebidos.
- Empresa inexistente: rejeição ou retorno vazio, conforme comportamento do sistema.
- Campo vazio: seleção obrigatória.
- Aviso W: aviso e avaliação do retorno.
- Falha técnica: mensagem genérica.
- Retorno vazio sem erro: mensagem de ausência.

Os casos de aviso e falha dependem de ambiente controlado ou futuro dublê; não são testes executados. Não há autorização de negócio adicional no relatório. Nenhuma execução SAP confirmada. A BAPI não consulta as tabelas Z dos PRs anteriores; demonstra integração com objeto padrão independente.
