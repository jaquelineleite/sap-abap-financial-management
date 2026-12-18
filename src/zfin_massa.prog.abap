REPORT zfin_massa.

PARAMETERS p_grava AS CHECKBOX DEFAULT space.

DATA lt_clientes TYPE STANDARD TABLE OF zfin_cliente WITH EMPTY KEY.
DATA lt_contas TYPE STANDARD TABLE OF zfin_conta WITH EMPTY KEY.
DATA lv_cliente TYPE zfin_cliente-cliente_id.
DATA lv_conta TYPE zfin_conta-conta_id.

START-OF-SELECTION.
  lt_clientes = VALUE #( ( mandt = sy-mandt cliente_id = 'TESTC00001' status = 'A' )
                         ( mandt = sy-mandt cliente_id = 'TESTC00002' status = 'I' ) ).
  lt_contas = VALUE #( ( mandt = sy-mandt conta_id = 'TESTA00001' cliente_id = 'TESTC00001' status = 'A' )
                       ( mandt = sy-mandt conta_id = 'TESTA00002' cliente_id = 'TESTC00001' status = 'A' )
                       ( mandt = sy-mandt conta_id = 'TESTA00003' cliente_id = 'TESTC00002' status = 'I' )
                       ( mandt = sy-mandt conta_id = 'TESTA00004' cliente_id = 'TESTC00002' status = 'A' ) ).

  IF p_grava = abap_false.
    WRITE / 'Simulacao: 2 clientes e 4 contas; nenhuma gravacao'.
    RETURN.
  ENDIF.

  AUTHORITY-CHECK OBJECT 'S_TABU_NAM'
    ID 'TABLE' FIELD 'ZFIN_CLIENTE'
    ID 'ACTVT' FIELD '02'.
  IF sy-subrc <> 0.
    WRITE / 'Sem autorizacao para gravar clientes'.
    RETURN.
  ENDIF.

  AUTHORITY-CHECK OBJECT 'S_TABU_NAM'
    ID 'TABLE' FIELD 'ZFIN_CONTA'
    ID 'ACTVT' FIELD '02'.
  IF sy-subrc <> 0.
    WRITE / 'Sem autorizacao para gravar contas'.
    RETURN.
  ENDIF.

  TRY.
      LOOP AT lt_clientes INTO DATA(ls_cliente).
        SELECT SINGLE cliente_id FROM zfin_cliente
          INTO @lv_cliente WHERE cliente_id = @ls_cliente-cliente_id.
        IF sy-subrc <> 0.
          INSERT zfin_cliente FROM @ls_cliente.
          IF sy-subrc <> 0.
            ROLLBACK WORK.
            WRITE / 'Falha ao inserir cliente'.
            RETURN.
          ENDIF.
        ENDIF.
      ENDLOOP.

      LOOP AT lt_contas INTO DATA(ls_conta).
        SELECT SINGLE cliente_id FROM zfin_cliente
          INTO @lv_cliente WHERE cliente_id = @ls_conta-cliente_id.
        IF sy-subrc <> 0.
          ROLLBACK WORK.
          WRITE / 'Cliente inexistente'.
          RETURN.
        ENDIF.
        SELECT SINGLE conta_id FROM zfin_conta
          INTO @lv_conta WHERE conta_id = @ls_conta-conta_id.
        IF sy-subrc <> 0.
          INSERT zfin_conta FROM @ls_conta.
          IF sy-subrc <> 0.
            ROLLBACK WORK.
            WRITE / 'Falha ao inserir conta'.
            RETURN.
          ENDIF.
        ENDIF.
      ENDLOOP.
      COMMIT WORK.
      WRITE / 'Massa processada sem sobrescrever registros existentes'.
    CATCH cx_sy_open_sql_db.
      ROLLBACK WORK.
      WRITE / 'Erro de banco de dados; gravacao revertida'.
  ENDTRY.
