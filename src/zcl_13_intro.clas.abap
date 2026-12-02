CLASS zcl_13_intro DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_intro IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA var type /lrn/s4d430_ind_ttype.
  DATA var2 type /lrn/s4d430_ind_struct.
  data var3 type /lrn/s4d430_ind_delem.
  data var4 type /LRN/S4D430_IND_CDS_View.

  SELECT from /lrn/s4d430_ind
  fields * into table @data(result).

  data price type /dmo/flight_price.

  price = '123456789012345.00'.

  out->write( price ).

  ENDMETHOD.
ENDCLASS.
