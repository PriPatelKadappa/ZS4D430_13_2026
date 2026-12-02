CLASS zcl_13_itab_sorted DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_itab_sorted IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA t_conn type z13t_flights.
  data con like line of t_conn.

  out->Write( 'The result set with database sorting' ).
  out->write( '------------------------------------------------------' ).

  SELECT *
  from /dmo/flight
  where carrier_id = 'LH'
  INTO table @DATA(con1).

  out->write( con1 ).
  out->write( '-------------------------------------------------------' ).

  out->Write( 'The result set after sorting my itab' ).
  out->write( '------------------------------------------------------' ).

  SELECT *
  from /dmo/flight
  where carrier_id = 'LH'
  INTO table @t_conn.

  out->write( t_conn ).

  ENDMETHOD.
ENDCLASS.
