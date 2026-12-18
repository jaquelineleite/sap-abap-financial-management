REPORT zfin_excecoes.

CLASS lcx_validacao DEFINITION INHERITING FROM cx_static_check.
  PUBLIC SECTION.
    DATA motivo TYPE string READ-ONLY.
    METHODS constructor IMPORTING iv_motivo TYPE string.
ENDCLASS.

CLASS lcx_validacao IMPLEMENTATION.
  METHOD constructor.
    super->constructor( ).
    motivo = iv_motivo.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_validacao DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS validar
      IMPORTING iv_conta TYPE zfin_id
      RETURNING VALUE(rv_cliente) TYPE zfin_id
      RAISING lcx_validacao.
ENDCLASS.

CLASS lcl_validacao IMPLEMENTATION.
  METHOD validar.
    CALL FUNCTION 'ZFIN_VALIDAR_CONTA'
      EXPORTING iv_conta = iv_conta
      IMPORTING ev_cliente = rv_cliente
      EXCEPTIONS
        conta_invalida = 1
        conta_inexistente = 2
        conta_inativa = 3
        cliente_invalido = 4
        OTHERS = 5.
    CASE sy-subrc.
      WHEN 0.
        RETURN.
      WHEN 1.
        RAISE EXCEPTION TYPE lcx_validacao
          EXPORTING iv_motivo = 'Informe a conta'.
      WHEN 2.
        RAISE EXCEPTION TYPE lcx_validacao
          EXPORTING iv_motivo = 'Conta inexistente'.
      WHEN 3.
        RAISE EXCEPTION TYPE lcx_validacao
          EXPORTING iv_motivo = 'Conta inativa'.
      WHEN 4.
        RAISE EXCEPTION TYPE lcx_validacao
          EXPORTING iv_motivo = 'Cliente invalido'.
      WHEN OTHERS.
        RAISE EXCEPTION TYPE lcx_validacao
          EXPORTING iv_motivo = 'Falha na validacao'.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.

PARAMETERS p_conta TYPE zfin_id.

START-OF-SELECTION.
  TRY.
      DATA(lv_cliente) = lcl_validacao=>validar( p_conta ).
      WRITE: / 'Conta validada. Cliente:', lv_cliente.
    CATCH lcx_validacao INTO DATA(lx_validacao).
      WRITE / lx_validacao->motivo.
    CATCH cx_sy_open_sql_db.
      WRITE / 'Falha tecnica de acesso aos dados'.
  ENDTRY.
