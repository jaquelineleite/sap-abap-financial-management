# PR 03 — Dicionário de dados

Modelo inicial de clientes e contas fictícias, em ABAP clássico. Dois domínios CHAR e dois elementos de dados reutilizáveis. Tabelas transparentes dependentes de mandante.

| Tabela | Chave | Outros campos |
|---|---|---|
| ZFIN_CLIENTE | MANDT, CLIENTE_ID | STATUS |
| ZFIN_CONTA | MANDT, CONTA_ID | CLIENTE_ID, STATUS |

Relacionamento lógico: cliente 1:N contas. Integridade referencial e estados A/I serão validados pela aplicação; não há chave estrangeira DDIC nem valores fixos de domínio nesta entrega. Lançamentos e valores monetários serão modelados em etapa posterior, incluindo moeda.

## Aceitação planejada
- Ativar domínios, elementos e tabelas nesta ordem.
- Conferir tipos, comprimentos e chaves no SE11/ADT.
- Verificar rejeição de chave duplicada no mesmo mandante.
- Verificar isolamento por mandante em ambiente autorizado.
- Verificar relacionamento lógico com massa fictícia na etapa seguinte.

Nenhum teste foi executado em SAP. XML de objetos preparado para revisão e validação de importação via abapGit; compatibilidade depende do release. Não usar dados reais.
