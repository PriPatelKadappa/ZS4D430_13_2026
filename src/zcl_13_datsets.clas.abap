CLASS zcl_13_datsets DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_datsets IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  select from /dmo/customer
  fields distinct customer_id,
  first_name , last_name
  order by last_name
  into @DATA(result).
  ENDSELECT.
  out->write( result ).
  ENDMETHOD.
ENDCLASS.
