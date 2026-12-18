# Matriz de rastreabilidade — etapa 19 / PR #20

| PR | Requisito | Artefato | Verificação prevista |
|---|---|---|---|
| [#1](https://github.com/jaquelineleite/sap-abap-financial-management/pull/1) | Governança | README.md; .github/workflows/quality.yml | Estrutura e CI |
| [#2](https://github.com/jaquelineleite/sap-abap-financial-management/pull/2) | Fundamentos | src/zfin_fundamentos.prog.abap | Cálculo de tarifa |
| [#3](https://github.com/jaquelineleite/sap-abap-financial-management/pull/3) | DDIC | src/zfin_cliente.tabl.xml; src/zfin_conta.tabl.xml | Ativação e chaves |
| [#4](https://github.com/jaquelineleite/sap-abap-financial-management/pull/4) | Massa fictícia | src/zfin_massa.prog.abap | Carga controlada |
| [#5](https://github.com/jaquelineleite/sap-abap-financial-management/pull/5) | Open SQL | src/zfin_consulta.prog.abap | Filtros e órfãos |
| [#6](https://github.com/jaquelineleite/sap-abap-financial-management/pull/6) | Relatórios | src/zfin_relatorio.prog.abap | Listagem |
| [#7](https://github.com/jaquelineleite/sap-abap-financial-management/pull/7) | ALV | src/zfin_alv.prog.abap | Exibição |
| [#8](https://github.com/jaquelineleite/sap-abap-financial-management/pull/8) | Function Module | src/zfin_funcoes.fugr.zfin_validar_conta.abap | Validação |
| [#9](https://github.com/jaquelineleite/sap-abap-financial-management/pull/9) | BAPI | src/zfin_bapi_empresa.prog.abap | Consulta autorizada |
| [#10](https://github.com/jaquelineleite/sap-abap-financial-management/pull/10) | Exceções | src/zfin_excecoes.prog.abap | Erros |
| [#11](https://github.com/jaquelineleite/sap-abap-financial-management/pull/11) | Debug | docs/pr-11-debug.md | Roteiro |
| [#12](https://github.com/jaquelineleite/sap-abap-financial-management/pull/12) | OO | src/zcl_fin_conta_servico.clas.abap | Serviço |
| [#13](https://github.com/jaquelineleite/sap-abap-financial-management/pull/13) | Clean Code | docs/pr-13-clean-code.md | Refatoração |
| [#15](https://github.com/jaquelineleite/sap-abap-financial-management/pull/15) | ABAP Unit | src/zcl_fin_codigo_resultado.clas.testclasses.abap | Sete testes escritos |
| [#16](https://github.com/jaquelineleite/sap-abap-financial-management/pull/16) | Dublês de entrada | docs/pr-16-dubles.md | Mapeamento único |
| [#17](https://github.com/jaquelineleite/sap-abap-financial-management/pull/17) | CDS | docs/pr-17-cds.md | Exemplo documental |
| [#18](https://github.com/jaquelineleite/sap-abap-financial-management/pull/18) | Conciliação cadastral | src/zfin_conciliacao.prog.abap | Conta ativa / cliente inativo |
| [#19](https://github.com/jaquelineleite/sap-abap-financial-management/pull/19) | Quality Gate | scripts/validar_objetos.py | XML e sintaxe |

PR #14 encerrado por duplicidade, sem entrega adicional. A coluna de verificação é planejamento, não resultado de execução SAP.

## Evidências confirmadas
- PR #16: [CI estático aprovado](https://github.com/jaquelineleite/sap-abap-financial-management/actions/runs/50373426616).
- PR #17: [CI estático aprovado](https://github.com/jaquelineleite/sap-abap-financial-management/actions/runs/50374027722).
- PR #18: [CI estático aprovado](https://github.com/jaquelineleite/sap-abap-financial-management/actions/runs/50374538304).
- PR #19: [CI estático aprovado](https://github.com/jaquelineleite/sap-abap-financial-management/actions/runs/50375045498).

## Critérios de aceite
Links e artefatos rastreáveis; documentação coerente com código; distinguir CI de execução SAP; preservar histórico. Para homologação: registrar release, ativação, massa, esperado, observado, data e evidência. Sem execução SAP confirmada. CDS é exemplo documental, ATC é roteiro e dublês não substituem FM.

## Apresentação ao Tech Lead (5 minutos)
1. Contexto: laboratório fictício para aprendizado ABAP, não experiência profissional SAP.
2. Mostrar DDIC, Open SQL e relatório ALV.
3. Explicar serviço OO, mapeamento único e testes escritos.
4. Mostrar CI real e a correção da assinatura do método obter.
5. Explicar limites e próximos passos em SAP.

**Pergunta:** Como rastrear um defeito? Vincular requisito, PR, objeto, cenário, evidência e correção. **Pergunta:** CI verde comprova execução SAP? Não; apenas os checks executados.
