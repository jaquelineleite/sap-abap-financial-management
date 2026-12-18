CLASS ltcl_fin_codigo_resultado DEFINITION
  FINAL
  FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS sucesso FOR TESTING.
    METHODS conta_invalida FOR TESTING.
    METHODS conta_inexistente FOR TESTING.
    METHODS conta_inativa FOR TESTING.
    METHODS cliente_invalido FOR TESTING.
    METHODS retorno_generico FOR TESTING.
    METHODS retorno_inesperado FOR TESTING.

ENDCLASS.

CLASS ltcl_fin_codigo_resultado IMPLEMENTATION.
  METHOD sucesso.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_fin_codigo_resultado=>obter( 0 )
      exp = '0' ).
  ENDMETHOD.

  METHOD conta_invalida.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_fin_codigo_resultado=>obter( 1 )
      exp = '1' ).
  ENDMETHOD.

  METHOD conta_inexistente.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_fin_codigo_resultado=>obter( 2 )
      exp = '2' ).
  ENDMETHOD.

  METHOD conta_inativa.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_fin_codigo_resultado=>obter( 3 )
      exp = '3' ).
  ENDMETHOD.

  METHOD cliente_invalido.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_fin_codigo_resultado=>obter( 4 )
      exp = '4' ).
  ENDMETHOD.

  METHOD retorno_generico.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_fin_codigo_resultado=>obter( 5 )
      exp = '5' ).
  ENDMETHOD.

  METHOD retorno_inesperado.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_fin_codigo_resultado=>obter( 9 )
      exp = '5' ).
  ENDMETHOD.
ENDCLASS.
