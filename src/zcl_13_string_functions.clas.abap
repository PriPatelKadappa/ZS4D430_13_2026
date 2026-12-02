CLASS zcl_13_string_functions DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_string_functions IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  select FROM /dmo/customer
  fields customer_id, last_name, first_name,
  street && ',' && ' ' && postal_code && ' ' &&  city as address_expr,
  concat( street, concat_with_space( ',', concat_with_space( postal_code, upper( city ), 1 ),1 ) ) as address_func
  into table @data(result).
  out->write( result ).
  ENDMETHOD.
ENDCLASS.
