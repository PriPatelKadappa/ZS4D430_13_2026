CLASS zcl_13_code_pushdown DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_CODE_PUSHDOWN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*
*    SELECT
*    FROM /dmo/flight
*    fields carrier_id, connection_id, flight_date,
*    seats_max - seats_occupied as seats_free
*    INTO TABLE @DATA(result).
*
*    out->write( result ).

SELECT from z13_sql_kapsel
fields CarrierId, ConnectionId,
seats_free into table @data(res).
out->write( res ).

  ENDMETHOD.
ENDCLASS.
