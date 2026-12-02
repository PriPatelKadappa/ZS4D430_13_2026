CLASS zcl_13_arth_ausdruck DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_ARTH_AUSDRUCK IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   SELECT
    FROM /dmo/flight
    fields carrier_id, connection_id, flight_date,
    seats_max - seats_occupied as seats_free,
    ( CAST( seats_occupied as FLTP ) * CAST( 100 as fltp ) ) / cast( seats_max as fltp ) as percntage

    INTO TABLE @DATA(result).

   out->write( result ).

*SELECT from z13_sql_kapsel
*fields CarrierId, ConnectionId,
*seats_free into table @data(res).
*out->write( res ).

  ENDMETHOD.
ENDCLASS.
