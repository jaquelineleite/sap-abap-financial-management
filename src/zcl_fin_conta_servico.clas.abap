CLASS zcl_fin_conta_servico DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES: BEGIN OF ty_resultado,
             cliente_id TYPE zfin_id,
             codigo     TYPE c LENGTH 1,
           END OF ty_resultado.

    CONSTANTS:
      gc_sucesso            TYPE c LENGTH 1 VALUE '0',
      gc_conta_invalida     TYPE c LENGTH 1 VALUE '1',
      gc_conta_inexistente  TYPE c LENGTH 1 VALUE '2',
      gc_conta_inativa      TYPE c LENGTH 1 VALUE '3',
      gc_cliente_invalido   TYPE c LENGTH 1 VALUE '4',
      gc_falha_desconhecida TYPE c LENGTH 1 VALUE '5'.

    METHODS validar_conta
      IMPORTING iv_conta TYPE zfin_id
      RETURNING VALUE(rs_resultado) TYPE ty_resultado
      RAISING cx_sy_open_sql_db.

  PRIVATE SECTION.
    METHODS mapear_codigo
      IMPORTING iv_subrc TYPE sy-subrc
      RETURNING VALUE(rv_codigo) TYPE c LENGTH 1.

ENDCLASS.

CLASS zcl_fin_conta_servico IMPLEMENTATION.
  METHOD validar_conta.
    CLEAR rs_resultado.

    CALL FUNCTION 'ZFIN_VALIDAR_CONTA'
      EXPORTING
        iv_conta = iv_conta
      IMPORTING
        ev_cliente = rs_resultado-cliente_id
      EXCEPTIONS
        conta_invalida = 1
        conta_inexistente = 2
        conta_inativa = 3
        cliente_invalido = 4
        OTHERS = 5.

    DATA(lv_subrc) = sy-subrc.
    rs_resultado-codigo = mapear_codigo( lv_subrc ).

    IF rs_resultado-codigo <> gc_sucesso.
      CLEAR rs_resultado-cliente_id.
    ENDIF.
  ENDMETHOD.

  METHOD mapear_codigo.
    CASE iv_subrc.
      WHEN 0.
        rv_codigo = gc_sucesso.
      WHEN 1.
        rv_codigo = gc_conta_invalida.
      WHEN 2.
        rv_codigo = gc_conta_inexistente.
      WHEN 3.
        rv_codigo = gc_conta_inativa.
      WHEN 4.
        rv_codigo = gc_cliente_invalido.
      WHEN OTHERS.
        rv_codigo = gc_falha_desconhecida.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
