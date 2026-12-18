CLASS zcl_fin_codigo_resultado DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES ty_codigo TYPE c LENGTH 1.

    CLASS-METHODS obter
      IMPORTING iv_subrc TYPE sy-subrc
      RETURNING VALUE(rv_codigo) TYPE ty_codigo.

ENDCLASS.

CLASS zcl_fin_codigo_resultado IMPLEMENTATION.
  METHOD obter.
    CASE iv_subrc.
      WHEN 0.
        rv_codigo = '0'.
      WHEN 1.
        rv_codigo = '1'.
      WHEN 2.
        rv_codigo = '2'.
      WHEN 3.
        rv_codigo = '3'.
      WHEN 4.
        rv_codigo = '4'.
      WHEN OTHERS.
        rv_codigo = '5'.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
