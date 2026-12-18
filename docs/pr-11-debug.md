# PR #11 — Debug e investigação de erros ABAP

## 1. Problema e objetivo
Uma conta pode falhar durante a validação sem que a mensagem exibida pelo relatório explique em qual etapa ocorreu o problema. O objetivo é ensinar como investigar falhas reais no **ZFIN_EXCECOES** e no Function Module **ZFIN_VALIDAR_CONTA**, sem alterar as regras implementadas nos PRs #08 e #10 nem alegar execução em SAP.

## 2. Escopo e solução
O PR adiciona um procedimento operacional documentado. Não altera código produtivo, banco, contratos de função ou tratamento de exceções.

Fluxo a investigar: parâmetro `p_conta` → `lcl_validacao=>validar` → `CALL FUNCTION 'ZFIN_VALIDAR_CONTA'` → `SELECT SINGLE` da conta → status da conta → `SELECT SINGLE` do cliente → status do cliente → `ev_cliente` ou exceção clássica → `sy-subrc` no chamador → `lcx_validacao` → saída.

### Roteiro reproduzível em ambiente SAP autorizado
1. Confirmar release ABAP, mandante, autorização de debug, ativação de `ZFIN_ID`, `ZFIN_CONTA`, `ZFIN_CLIENTE`, grupo de funções e programa. Não usar dados pessoais nem produção.
2. Preparar exclusivamente massa fictícia e isolar o mandante. Conferir IDs e estados na SE16N/consulta autorizada; não modificar dados manualmente em produção.
3. Abrir SE38/SA38 para `ZFIN_EXCECOES`. Em sessão de teste, inserir `/h` antes da execução ou definir breakpoint externo/sessão conforme cenário e permissão.
4. Definir breakpoints no início de `lcl_validacao=>validar`, em `CALL FUNCTION`, nos dois `SELECT SINGLE` de `ZFIN_VALIDAR_CONTA`, nos `IF` de validação e em `CASE sy-subrc`. Entrar no FM com *Step Into* (F5) quando disponível.
5. Acompanhar `p_conta`, `iv_conta`, `ls_conta-cliente_id`, `ls_conta-status`, `lv_status`, `ev_cliente` e `sy-subrc`. Registrar os valores **antes** de executar outra instrução que possa sobrescrever `sy-subrc`.
6. Comparar valor encontrado, decisão condicional, exceção disparada e resultado exibido. Em exceção ou dump, consultar ST22 somente com autorização e anonimizar identificadores, usuários e dados.
7. Encerrar o debug, verificar ausência de mudanças persistidas e anexar somente evidências realmente obtidas, com ambiente/mandante mascarados, data e resultado.

## 3. Hipóteses verificáveis — não são defeitos confirmados
| Hipótese | Ponto de verificação | Evidência necessária |
|---|---|---|
| Conta não informada | `iv_conta IS INITIAL` | Entrada, ramo e exceção `conta_invalida` |
| Conta inexistente | Primeiro `SELECT SINGLE` | `sy-subrc <> 0`; exceção `conta_inexistente` |
| Conta inativa | `ls_conta-status <> 'A'` | Status lido; `conta_inativa` |
| Cliente não encontrado | Segundo `SELECT SINGLE` | `sy-subrc <> 0`; `cliente_invalido` |
| Cliente inativo | `lv_status <> 'A'` | Valor lido; `cliente_invalido` |
| Conta e cliente ativos | Antes de `ENDFUNCTION` | `ev_cliente` preenchido; retorno `sy-subrc = 0` |
| Erro técnico SQL | Ponto de falha real ou cenário controlado por profissional autorizado | Exceção técnica, contexto protegido e mensagem segura — **não provocar falhas em produção** |

O `sy-subrc` do `CALL FUNCTION` usa o mapeamento do PR #10 (0 a 5); ele **não é necessariamente o mesmo** `sy-subrc` observado dentro do FM em cada SELECT. Essa distinção evita diagnósticos errados.

## 4. Exemplos didáticos
**Exemplo A — entrada vazia:** `p_conta` vazio entra no FM; a condição inicial dispara `conta_invalida`; no relatório, `sy-subrc = 1` e a mensagem esperada é «Informe a conta».

**Exemplo B — cliente inativo:** a conta é encontrada e está ativa, mas a consulta do cliente retorna status diferente de `A`. O FM sinaliza `cliente_invalido`; o relatório mapeia `sy-subrc = 4` para «Cliente invalido». Não confundir com conta inativa (`sy-subrc = 3`).

**Exemplo C — sucesso:** conta e cliente ativos retornam o identificador do cliente; `sy-subrc = 0`; a tela exibe a identificação do cliente.

São resultados **esperados por inspeção do código**, não saídas observadas de um SAP.

## 5. Boas práticas e decisões técnicas
- **Não duplicar a regra de negócio:** depurar o FM já reutilizado no relatório.
- **Diagnóstico por camadas:** separar parâmetro, consulta, regra de negócio, exceção clássica e mapeamento OO.
- **Observabilidade proporcional:** registrar hipótese, passo, entrada fictícia, resultado esperado e resultado observado sem expor dados sensíveis.
- **Sem alteração de estado:** breakpoints e consultas de leitura; nenhuma gravação ou `COMMIT WORK` adicionados.
- **Sem mascarar bugs:** não editar código apenas para “fazer o CI ficar verde”; corrigir causa comprovada.
- **Limites:** ABAP debugger/SE38/SE37/ST22 exigem SAP autorizado; CI e abaplint não substituem execução nem ativação SAP.

## 6. Testes planejados e critérios de aceite
| ID | Cenário | Resultado esperado |
|---|---|---|
| DBG-01 | Parâmetro vazio | Exceção de conta inválida, mensagem compreensível |
| DBG-02 | ID inexistente | Exceção de conta inexistente |
| DBG-03 | Conta inativa | Exceção de conta inativa |
| DBG-04 | Cliente ausente | Exceção de cliente inválido |
| DBG-05 | Cliente inativo | Exceção de cliente inválido |
| DBG-06 | Conta/cliente ativos | ID correto e sem exceção |
| DBG-07 | Erro SQL controlado e autorizado | Mensagem genérica, nenhum detalhe sensível exibido |

**Aceite de Git/CI:** somente o roteiro e a descrição deste PR; análise estática verde; comparação de diff sem regressão. **Aceite SAP:** execução real dos cenários quando houver ambiente; neste PR permanece pendente.

## 7. Registro de evidências (preencher após execução)
| Caso | Ambiente/release | Data | Entrada fictícia | Resultado observado | Evidência (link mascarado) | Situação |
|---|---|---|---|---|---|---|
| DBG-01 a DBG-07 | Não disponibilizado | — | — | Não executado em SAP | Nenhuma | Pendente |

Não anexar imagens fabricadas nem afirmar que o debug foi realizado. Capturas precisam esconder usuário, mandante sensível, credenciais e dados pessoais.

## 8. Perguntas e respostas para entrevista com Tech Lead
**P: Como você investigaria uma falha neste projeto?**  
R: Partiria de um caso reproduzível, isolaria entrada, FM e apresentação, usaria breakpoints nos SELECTs e no mapeamento de `sy-subrc`, anotaria esperado versus observado e registraria a causa antes de alterar código.

**P: Por que acompanhar `sy-subrc` imediatamente após o SELECT?**  
R: É um campo de sistema reutilizado. Uma instrução posterior pode modificar seu valor, portanto a análise deve respeitar o ponto exato de retorno.

**P: Como diferenciar erro de dados de erro de integração?**  
R: Verificaria se as consultas retornaram registros e estados válidos; depois distinguiria exceções funcionais do FM de `cx_sy_open_sql_db`, sem revelar detalhes internos ao usuário.

**P: O que você considera evidência válida?**  
R: Run do CI com SHA e conclusão, ou, no SAP, captura/log datado de execução autorizada com entrada fictícia, resultado e ambiente. Um teste apenas descrito não é uma execução.

**P: Por que não adicionar logs persistentes agora?**  
R: O objetivo é treinar depuração e delimitar o defeito; adicionar persistência requer regras de retenção, segurança e escopo próprios.

## 9. Explicação para apresentação em 60 segundos
“Este PR não cria novas regras bancárias; ele torna a investigação das regras existentes repetível. Documentei onde colocar breakpoints, quais variáveis acompanhar e como separar retorno do banco, exceção do módulo e mensagem do relatório. Preparei cenários positivos, negativos e técnicos sem alterar as funcionalidades anteriores. A análise estática do GitHub pode ser comprovada, mas debug e testes em SAP continuam pendentes até existir acesso autorizado.”

## 10. Limitações e próximos passos
- Sem ambiente SAP disponibilizado: não há evidências SE38, SE37, ST22, SAT, ST05 ou ABAP Unit.
- Debug em produção fora do escopo.
- O PR #12 deverá introduzir ABAP OO reutilizável de modo incremental, sem reimplementar a validação do PR #08.
