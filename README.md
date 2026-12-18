# SAP ABAP Financial Management

Laboratório educacional de desenvolvimento SAP ABAP aplicado à gestão financeira com **dados fictícios**, organizado em 20 etapas incrementais (numeração GitHub até #21 devido a um PR duplicado encerrado).

> **Estado atual:** objetos ABAP versionados e análise estática aprovada até o PR #19. Não há execução confirmada em SAP. CDS e ATC permanecem documentais.

## Objetivo
Praticar lógica ABAP, Open SQL, relatórios, ALV, Function Modules, BAPIs, Debug, ABAP OO, CDS Views e ABAP Unit, priorizando requisitos de uma oportunidade de desenvolvimento ABAP Júnior.

## Estrutura
- `docs/arquitetura.md`: componentes e decisões.
- `docs/roadmap.md`: planejamento dos 20 PRs.
- `docs/ambiente-sap.md`: pré-requisitos e limites do laboratório.
- `docs/entrevista.md`: perguntas e respostas técnicas.
- `.github/workflows/quality.yml`: verificações automatizadas iniciais.
- `.abaplint.json`: configuração inicial da análise estática (ajustar para release real).

## Desenvolvimento e qualidade
1. Criar branch por entrega e especificar critérios de aceitação.
2. Implementar objetos ABAP em sistema autorizado e sincronizar pelo abapGit quando disponível.
3. Executar testes/Debug e registrar **evidências reais**, sem dados sensíveis.
4. Abrir Pull Request com análise estática, revisão e status do CI.
5. Não fazer merge se as verificações obrigatórias falharem.

A pipeline deste estágio verifica arquivos e roda abaplint; **ela não substitui compilação, ATC ou ABAP Unit em ambiente SAP**. A compatibilidade entre ABAP clássico e ABAP Cloud será validada antes de desenvolver interfaces específicas.

## Próxima entrega
**Próxima etapa:** auditoria e correções incrementais antes do release.

## Documentação
- [Arquitetura](docs/arquitetura.md)
- [Roadmap](docs/roadmap.md)
- [Preparação SAP](docs/ambiente-sap.md)
- [Entrevista](docs/entrevista.md)
- [Matriz de rastreabilidade e evidências](docs/rastreabilidade.md)
- [Auditoria técnica](docs/auditoria-tecnica.md)

## Aviso
Projeto independente de portfólio; não afiliado à SAP ou a empregadores. Nenhuma experiência profissional ABAP é reivindicada por este repositório.

## Instalação
- [Guia de instalação e verificações locais](docs/instalacao.md)
