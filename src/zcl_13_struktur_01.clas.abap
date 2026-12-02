CLASS zcl_13_struktur_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_struktur_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  TYPES: begin of st_name,

         vorname type /dmo/first_name,
         nachname type /dmo/last_name,

         end of st_name.

         DATA name type st_name.
         name-vorname = 'Priya'.
         name-nachname = 'Kad'.

         out->Write( name ).

         DATA name2 type z13s_name.
         name2-first_name = 'priyanka'.
         name2-address-city = 'bangalore'.

         out->write( name2 ).
  ENDMETHOD.
ENDCLASS.
