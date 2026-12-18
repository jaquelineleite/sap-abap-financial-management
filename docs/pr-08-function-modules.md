# PR 08 — Function Modules

Grupo ZFIN_FUNCOES e módulo ZFIN_VALIDAR_CONTA. Entrada IV_CONTA (ZFIN_ID), saída EV_CLIENTE (ZFIN_ID). Valida existência e status ativo da conta e do cliente. Somente leitura.

## Exemplo de chamada
```abap
DATA lv_cliente TYPE zfin_id.
CALL FUNCTION 'ZFIN_VALIDAR_CONTA'
  EXPORTING iv_conta = 'TESTA00001'
  IMPORTING ev_cliente = lv_cliente
  EXCEPTIONS
    conta_invalida = 1
    conta_inexistente = 2
    conta_inativa = 3
    cliente_invalido = 4
    OTHERS = 5.
```

## Aceitação planejada (SE37)
- TESTA00001: cliente TESTC00001.
- TESTA00002: cliente TESTC00001.
- TESTA00003: CONTA_INATIVA.
- ID vazio: CONTA_INVALIDA.
- ID inexistente: CONTA_INEXISTENTE.
- Conta ativa com cliente ausente ou inativo: CLIENTE_INVALIDO (massa controlada).

Sem RFC, sem gravação, sem autorização de negócio. Metadados abapGit e includes precisam de validação de importação/ativação no SAP clássico; include UXX é gerado pelo SAP. Não houve execução SE37. Não é uma BAPI.
