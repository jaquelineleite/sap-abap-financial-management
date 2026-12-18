REPORT zfin_conciliacao.

START-OF-SELECTION.
  SELECT a~conta_id, a~cliente_id, a~status,
         c~status AS status_cliente
    FROM zfin_conta AS a
    INNER JOIN zfin_cliente AS c ON c~cliente_id = a~cliente_id
    WHERE a~status = 'A' AND c~status = 'I'
    ORDER BY a~conta_id
    INTO TABLE @DATA(lt_divergencias).

  WRITE / 'Contas ativas vinculadas a clientes inativos:'.
  LOOP AT lt_divergencias INTO DATA(ls_divergencia).
    WRITE: / ls_divergencia-conta_id,
             ls_divergencia-cliente_id,
             ls_divergencia-status,
             ls_divergencia-status_cliente.
  ENDLOOP.

  WRITE: / 'Total de divergencias:', lines( lt_divergencias ).
