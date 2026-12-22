CLASS cx_fpm DEFINITION PUBLIC INHERITING FROM cx_static_check CREATE PUBLIC.
* Superclass, interface, attributes and constructor parameters per
* sapdatasheet.org/abap/clas/cx_fpm.html

  PUBLIC SECTION.
    INTERFACES if_t100_message.

    DATA msgv1 TYPE symsgv.
    DATA msgv2 TYPE symsgv.
    DATA msgv3 TYPE symsgv.
    DATA msgv4 TYPE symsgv.

    METHODS constructor
      IMPORTING
        textid   LIKE if_t100_message=>t100key OPTIONAL
        previous LIKE previous OPTIONAL
        msgv1    TYPE symsgv OPTIONAL
        msgv2    TYPE symsgv OPTIONAL
        msgv3    TYPE symsgv OPTIONAL
        msgv4    TYPE symsgv OPTIONAL.
ENDCLASS.

CLASS cx_fpm IMPLEMENTATION.

  METHOD constructor.
    super->constructor( previous = previous ).
    me->msgv1 = msgv1.
    me->msgv2 = msgv2.
    me->msgv3 = msgv3.
    me->msgv4 = msgv4.
    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
