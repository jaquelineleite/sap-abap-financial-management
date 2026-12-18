# Etapa 18 — Quality Gate e ATC (PR #19)

## Problema e solução
O pipeline inicial permitia ausência de código ABAP e não verificava XML dos objetos. Agora o código é obrigatório, os XML são analisados e programas/classes principais precisam de metadados correspondentes. Mantemos abaplint 2.115.5 e check_syntax.

## Boas práticas
Fail fast, versão fixa do linter, permissões somente leitura, script Python sem dependências externas e mensagens de erro identificando arquivos. Não alterar regras funcionais. A validação XML verifica sintaxe, não semântica SAP nem todos os tipos de objetos.

## Cenários planejados
| ID | Condição | Esperado |
|---|---|---|
| QG-01 | XML bem formado e metadados presentes | Sucesso |
| QG-02 | XML inválido | Falha |
| QG-03 | Programa sem XML | Falha |
| QG-04 | Classe principal sem XML | Falha |
| QG-05 | Código vazio | Falha |
| QG-06 | Erro de sintaxe ABAP | Falha no abaplint |
| QG-07 | src ausente | Falha |

## ATC — roteiro em SAP
Confirmar release e autorizações; selecionar variante ATC aprovada pela equipe, executar sobre pacote do laboratório, registrar variante, data, objetos, findings e severidade; corrigir e repetir. Não declarar ATC executado sem ambiente SAP. ABAP Unit também requer execução real.

## Entrevista Tech Lead
**Por que dois checks?** XML e presença de metadados verificam estrutura; abaplint verifica sintaxe ABAP.
**CI verde garante qualidade funcional?** Não, requer testes e ativação SAP.
**Como tratar findings ATC?** Investigar, corrigir e registrar justificativas para exceções aprovadas.
**O que falta?** Testes negativos automatizados do próprio script e execução ATC/ABAP Unit no SAP.

## Evidências
CI do novo SHA pendente. Cenários acima planejados, não executados individualmente. Nenhuma evidência SAP produzida.
