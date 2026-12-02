CLASS zcl_13_itab_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_itab_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  TYPES: begin of st_person_nested,

         vorname type /dmo/first_name,
         nachname type /dmo/last_name,

         address type z13t_addresses,

         end of st_person_nested.

         DATA name type st_person_nested.
         name-vorname = 'Priya'.
         name-nachname = 'Kad'.
*         name-address =

         out->Write( name ).

         DATA name2 type z13s_name.
         name2-first_name = 'priyanka'.
         name2-last_name = 'KAD'.

         out->write( name2 ).

*         DATA name3 include z13s_
  ENDMETHOD.
ENDCLASS.
