REPORT zfin_alv.

PARAMETERS p_status TYPE zfin_status DEFAULT 'A'.
DATA lo_alv TYPE REF TO cl_salv_table.

START-OF-SELECTION.
  IF p_status <> 'A' AND p_status <> 'I'.
    WRITE / 'Status invalido'.
    RETURN.
  ENDIF.

  SELECT a~conta_id, a~cliente_id, a~status AS status_conta,
         c~status AS status_cliente
    FROM zfin_conta AS a
    INNER JOIN zfin_cliente AS c ON c~cliente_id = a~cliente_id
    WHERE a~status = @p_status
    ORDER BY a~conta_id
    INTO TABLE @DATA(lt_contas).

  IF lt_contas IS INITIAL.
    WRITE / 'Nenhuma conta encontrada'.
    RETURN.
  ENDIF.

  TRY.
      cl_salv_table=>factory(
        IMPORTING r_salv_table = lo_alv
        CHANGING t_table = lt_contas ).
      lo_alv->get_functions( )->set_all( abap_true ).
      lo_alv->get_columns( )->set_optimize( abap_true ).
      lo_alv->get_display_settings( )->set_list_header( 'Contas ficticias' ).
      lo_alv->display( ).
    CATCH cx_salv_msg.
      WRITE / 'Falha na exibicao do relatorio'.
  ENDTRY.
