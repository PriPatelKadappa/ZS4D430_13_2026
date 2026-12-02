CLASS zcl_13_insert_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_insert_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  insert z13testemployee from @( value #( employee_id = '00001' ) ).
  out->write( 'success' ).


  ENDMETHOD.
ENDCLASS.
