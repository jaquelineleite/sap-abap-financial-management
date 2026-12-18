FUNCTION zfin_validar_conta.
  CLEAR ev_cliente.
  IF iv_conta IS INITIAL.
    RAISE conta_invalida.
  ENDIF.

  SELECT SINGLE cliente_id, status FROM zfin_conta
    WHERE conta_id = @iv_conta
    INTO @DATA(ls_conta).
  IF sy-subrc <> 0.
    RAISE conta_inexistente.
  ENDIF.
  IF ls_conta-status <> 'A'.
    RAISE conta_inativa.
  ENDIF.

  SELECT SINGLE status FROM zfin_cliente
    WHERE cliente_id = @ls_conta-cliente_id
    INTO @DATA(lv_status).
  IF sy-subrc <> 0 OR lv_status <> 'A'.
    RAISE cliente_invalido.
  ENDIF.
  ev_cliente = ls_conta-cliente_id.
ENDFUNCTION.
