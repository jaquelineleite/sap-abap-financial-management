# Tratamento de exceções

## Contexto
O módulo do PR 08 retorna exceções clássicas. O relatório ZFIN_EXCECOES adapta esse contrato para exceções orientadas a objetos, sem duplicar consultas.

## Fluxo
Entrada → método validar → Function Module → SY-SUBRC → retorno ou LCX_VALIDACAO → TRY/CATCH na apresentação. Falhas Open SQL propagadas recebem mensagem técnica genérica.

## Decisões
CX_STATIC_CHECK explicita a obrigação de tratar ou declarar a exceção. A classe local limita o escopo do exemplo. Mensagens não exibem detalhes de banco. OTHERS é um fallback genérico, não diagnóstico completo. Não há gravação, logging persistente nem catálogo T100 nesta etapa.

## Cenários planejados
| Entrada | Esperado |
|---|---|
| TESTA00001 | Cliente TESTC00001 |
| vazio | Informe a conta |
| ID inexistente | Conta inexistente |
| TESTA00003 | Conta inativa |
| Conta ativa com cliente inválido | Cliente invalido |
| Falha SQL controlada | Mensagem técnica genérica |

## Entrevista
Por que não repetir SELECT? Reutilizar a regra existente evita divergência.
Por que CX_STATIC_CHECK? O contrato torna explícito o tratamento da exceção.
Por que separar apresentação? A regra pode ser chamada sem WRITE.

## Limitações
Cenários planejados, sem execução SAP. A ativação do FM é pré-requisito. Não captura todos os possíveis erros de runtime. O fallback clássico usa a mesma classe de validação; uma taxonomia técnica mais granular pode evoluir posteriormente.
