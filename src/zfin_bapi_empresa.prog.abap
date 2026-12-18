REPORT zfin_bapi_empresa.

PARAMETERS p_bukrs TYPE bukrs OBLIGATORY.
DATA ls_empresa TYPE bapi0002_2.
DATA ls_retorno TYPE bapireturn.

START-OF-SELECTION.
  CALL FUNCTION 'BAPI_COMPANYCODE_GETDETAIL'
    EXPORTING
      companycodeid = p_bukrs
    IMPORTING
      companycode_detail = ls_empresa
      return = ls_retorno
    EXCEPTIONS
      OTHERS = 1.

  IF sy-subrc <> 0.
    WRITE / 'Falha tecnica na chamada da BAPI'.
    RETURN.
  ENDIF.

  CASE ls_retorno-type.
    WHEN 'E' OR 'A' OR 'X'.
      WRITE / 'Consulta rejeitada'.
      RETURN.
    WHEN 'W'.
      WRITE / 'Consulta retornou aviso'.
  ENDCASE.

  IF ls_empresa IS INITIAL.
    WRITE / 'Nenhum detalhe retornado'.
    RETURN.
  ENDIF.

  WRITE: / 'Empresa consultada:', p_bukrs,
         / 'Detalhes recebidos com sucesso'.
