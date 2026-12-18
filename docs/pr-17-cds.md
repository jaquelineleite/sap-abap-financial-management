# Etapa 16 — CDS Views (PR #17)

## Problema e solução
Centralizar uma projeção de leitura das contas fictícias, sem repetir SQL nos consumidores. O exemplo usa CDS clássico compatível em princípio com a linha ABAP 7.50 configurada no laboratório; o release real precisa ser confirmado.

## Exemplo para ADT (não ativado)
```abap
@AbapCatalog.sqlViewName: 'ZFINVCONTA'
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Consulta de contas ficticias'
define view ZFIN_CDS_CONTA as select from zfin_conta
{
  key conta_id,
      cliente_id,
      status
}
```

## Decisões e boas práticas
Projeção explícita, chave semântica, sem SELECT *, sem gravação e sem alteração dos objetos anteriores. O mandante é tratado conforme regras CDS do release. A anotação #CHECK não cria autorização por si só: definir e testar DCL antes de disponibilizar dados reais. Não publicar serviço OData neste escopo.

## Cenários planejados
| ID | Cenário | Esperado |
|---|---|---|
| CDS-01 | Conta fictícia existente | Campos projetados correspondem à tabela |
| CDS-02 | Tabela vazia | Nenhuma linha |
| CDS-03 | Filtro por conta | Apenas a conta solicitada |
| CDS-04 | Mandantes distintos | Isolamento conforme configuração SAP |
| CDS-05 | Usuário sem autorização | Acesso negado conforme DCL implementada |

## Evidências e limitações
Exemplo documental, não objeto DDLS importável. Sem SAP/ADT não há confirmação de ativação, DCL, execução SQL ou resultados. CI do repositório não valida o código dentro deste bloco Markdown. Próximo passo em SAP: criar Data Definition, validar release, implementar DCL, ativar e registrar resultados com massa fictícia.

## Entrevista Tech Lead
**Por que CDS?** Reutilização de modelo de leitura e semântica centralizada.

**Por que não view entity?** A configuração atual aponta para 7.50; view entity depende de release mais recente. Confirmar ambiente antes de escolher.

**#CHECK garante segurança?** Não; requer controle de acesso efetivo e testes.

**Como comprovar?** Ativação ADT e comparação de resultados com a tabela em ambiente autorizado.
