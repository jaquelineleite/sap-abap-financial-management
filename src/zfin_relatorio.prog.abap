REPORT zfin_relatorio LINE-SIZE 100.

DATA gv_cliente TYPE zfin_cliente-cliente_id.
SELECT-OPTIONS s_cli FOR gv_cliente.
PARAMETERS p_ativos AS CHECKBOX DEFAULT 'X'.

DATA gv_total TYPE i.

TOP-OF-PAGE.
  WRITE: / 'Relatorio cadastral de contas - laboratorio',
         / 'Data:', sy-datum, 'Mandante:', sy-mandt.
  ULINE.
  WRITE: / 'Conta', 20 'Cliente', 40 'Status conta', 60 'Status cliente'.
  ULINE.

START-OF-SELECTION.
  SELECT a~conta_id, a~cliente_id, a~status AS status_conta,
         c~status AS status_cliente
    FROM zfin_conta AS a
    INNER JOIN zfin_cliente AS c ON c~cliente_id = a~cliente_id
    WHERE a~cliente_id IN @s_cli
      AND ( @p_ativos = @abap_false OR a~status = 'A' )
    ORDER BY a~cliente_id, a~conta_id
    INTO TABLE @DATA(lt_resultado).

  LOOP AT lt_resultado INTO DATA(ls_resultado).
    WRITE: / ls_resultado-conta_id, 20 ls_resultado-cliente_id,
             40 ls_resultado-status_conta, 60 ls_resultado-status_cliente.
    gv_total = gv_total + 1.
  ENDLOOP.

  IF gv_total = 0.
    WRITE / 'Nenhuma conta encontrada para os filtros'.
  ENDIF.

END-OF-SELECTION.
  ULINE.
  WRITE: / 'Total de contas exibidas:', gv_total.
