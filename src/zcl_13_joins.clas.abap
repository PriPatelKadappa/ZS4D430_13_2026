CLASS zcl_13_joins DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_joins IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  select from /dmo/carrier as a
  inner join /dmo/connection as c
  on a~carrier_id = c~carrier_id
  fields a~carrier_id,
            connection_id as connection,
            airport_from_id,
            airport_to_id
            into table @data(result).
            out->write( result ).

  ENDMETHOD.
ENDCLASS.
