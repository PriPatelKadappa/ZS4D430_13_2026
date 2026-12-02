CLASS zcl_13_filter DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_filter IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  select from /DMO/I_Connection_R
  fields AirlineID, ConnectionID, \_Airline-Name, \_Airline\_Currency-CurrencyISOCode
   into table @DATA(result).
  out->write( result ).
  ENDMETHOD.
ENDCLASS.
