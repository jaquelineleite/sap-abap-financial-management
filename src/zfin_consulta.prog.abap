REPORT zfin_consulta.

PARAMETERS p_status TYPE zfin_status DEFAULT 'A'.

START-OF-SELECTION.
  IF p_status <> 'A' AND p_status <> 'I'.
    WRITE / 'Status invalido: informe A ou I'.
    RETURN.
  ENDIF.

  SELECT a~conta_id, a~cliente_id, a~status
    FROM zfin_conta AS a
    INNER JOIN zfin_cliente AS c ON c~cliente_id = a~cliente_id
    WHERE a~status = @p_status
    ORDER BY a~conta_id
    INTO TABLE @DATA(lt_contas).

  WRITE / 'Contas com cliente cadastrado:'.
  LOOP AT lt_contas INTO DATA(ls_conta).
    WRITE: / ls_conta-conta_id, ls_conta-cliente_id, ls_conta-status.
  ENDLOOP.
  IF lt_contas IS INITIAL.
    WRITE / 'Nenhum registro encontrado'.
  ENDIF.

  SELECT status, COUNT( * ) AS quantidade
    FROM zfin_conta
    GROUP BY status
    ORDER BY status
    INTO TABLE @DATA(lt_totais).

  WRITE / 'Totais por status (sem filtro):'.
  LOOP AT lt_totais INTO DATA(ls_total).
    WRITE: / ls_total-status, ls_total-quantidade.
  ENDLOOP.

  SELECT a~conta_id, a~cliente_id
    FROM zfin_conta AS a
    LEFT OUTER JOIN zfin_cliente AS c ON c~cliente_id = a~cliente_id
    WHERE c~cliente_id IS NULL
    ORDER BY a~conta_id
    INTO TABLE @DATA(lt_orfas).

  WRITE / 'Contas sem cliente cadastrado:'.
  LOOP AT lt_orfas INTO DATA(ls_orfa).
    WRITE: / ls_orfa-conta_id, ls_orfa-cliente_id.
  ENDLOOP.
  IF lt_orfas IS INITIAL.
    WRITE / 'Nenhuma divergencia encontrada'.
  ENDIF.
