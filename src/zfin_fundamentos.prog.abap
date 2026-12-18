REPORT zfin_fundamentos.

PARAMETERS p_valor TYPE p LENGTH 8 DECIMALS 2 DEFAULT '100.00'.
PARAMETERS p_taxa TYPE p LENGTH 5 DECIMALS 2 DEFAULT '2.50'.

DATA lv_tarifa TYPE p LENGTH 8 DECIMALS 2.
DATA lv_total TYPE p LENGTH 8 DECIMALS 2.

START-OF-SELECTION.
  IF p_valor <= 0 OR p_taxa < 0 OR p_taxa > 100.
    WRITE / 'Entrada invalida'.
    RETURN.
  ENDIF.

  lv_tarifa = p_valor * p_taxa / 100.
  lv_total = p_valor + lv_tarifa.

  WRITE: / 'Valor original:', p_valor,
         / 'Tarifa:', lv_tarifa,
         / 'Total:', lv_total.
