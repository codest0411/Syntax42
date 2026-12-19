REPORT z_syntax42.

TYPES tt_int_tab TYPE STANDARD TABLE OF i WITH EMPTY KEY.
TYPES: BEGIN OF ty_freq,
         ch    TYPE c LENGTH 1,
         count TYPE i,
       END OF ty_freq,
       tt_freq_tab TYPE STANDARD TABLE OF ty_freq WITH KEY ch.

CLASS lcl_syntax42 DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS:
      answer42 RETURNING VALUE(rv_val) TYPE i,
      fibonacci IMPORTING iv_n TYPE i RETURNING VALUE(rt_seq) TYPE tt_int_tab,
      is_prime IMPORTING iv_n TYPE i RETURNING VALUE(rv_ok) TYPE abap_bool,
      reverse_str IMPORTING iv_s TYPE string RETURNING VALUE(rv_out) TYPE string,
      is_palindrome IMPORTING iv_s TYPE string RETURNING VALUE(rv_ok) TYPE abap_bool,
      factorial IMPORTING iv_n TYPE i RETURNING VALUE(rv_val) TYPE int8,
      bin_to_dec IMPORTING iv_bits TYPE string RETURNING VALUE(rv_val) TYPE i,
      sort_nums IMPORTING it_nums TYPE tt_int_tab RETURNING VALUE(rt_out) TYPE tt_int_tab,
      gcd IMPORTING iv_a TYPE i iv_b TYPE i RETURNING VALUE(rv_val) TYPE i,
      guess_check IMPORTING iv_guess TYPE i iv_target TYPE i RETURNING VALUE(rv_msg) TYPE string,
      min_max IMPORTING it_nums TYPE tt_int_tab EXPORTING ev_min TYPE i ev_max TYPE i,
      char_freq IMPORTING iv_s TYPE string RETURNING VALUE(rt_freq) TYPE tt_freq_tab,
      c_to_f IMPORTING iv_c TYPE f RETURNING VALUE(rv_f) TYPE f,
      even_or_odd IMPORTING iv_n TYPE i RETURNING VALUE(rv_msg) TYPE string,
      calc IMPORTING iv_a TYPE f iv_b TYPE f iv_op TYPE c RETURNING VALUE(rv_res) TYPE f.
ENDCLASS.

CLASS lcl_syntax42 IMPLEMENTATION.
  METHOD answer42.
    rv_val = 6 * 7.
  ENDMETHOD.

  METHOD fibonacci.
    DATA(lv_a) = 0.
    DATA(lv_b) = 1.
    DO iv_n TIMES.
      APPEND lv_a TO rt_seq.
      DATA(lv_next) = lv_a + lv_b.
      lv_a = lv_b.
      lv_b = lv_next.
    ENDDO.
  ENDMETHOD.

  METHOD is_prime.
    IF iv_n < 2.
      rv_ok = abap_false.
      RETURN.
    ENDIF.
    DATA(lv_d) = 2.
    WHILE lv_d * lv_d <= iv_n.
      IF iv_n MOD lv_d = 0.
        rv_ok = abap_false.
        RETURN.
      ENDIF.
      lv_d = lv_d + 1.
    ENDWHILE.
    rv_ok = abap_true.
  ENDMETHOD.

  METHOD reverse_str.
    DATA(lv_len) = strlen( iv_s ).
    WHILE lv_len > 0.
      lv_len = lv_len - 1.
      rv_out = rv_out && iv_s+lv_len(1).
    ENDWHILE.
  ENDMETHOD.

  METHOD is_palindrome.
    DATA(lv_low) = to_lower( iv_s ).
    rv_ok = xsdbool( lv_low = reverse_str( lv_low ) ).
  ENDMETHOD.

  METHOD factorial.
    rv_val = 1.
    DATA(lv_i) = 2.
    WHILE lv_i <= iv_n.
      rv_val = rv_val * lv_i.
      lv_i = lv_i + 1.
    ENDWHILE.
  ENDMETHOD.

  METHOD bin_to_dec.
    rv_val = 0.
    DATA(lv_i) = 0.
    WHILE lv_i < strlen( iv_bits ).
      rv_val = rv_val * 2 + COND i( WHEN iv_bits+lv_i(1) = '1' THEN 1 ELSE 0 ).
      lv_i = lv_i + 1.
    ENDWHILE.
  ENDMETHOD.

  METHOD sort_nums.
    rt_out = it_nums.
    SORT rt_out ASCENDING.
  ENDMETHOD.

  METHOD gcd.
    DATA(lv_a) = iv_a.
    DATA(lv_b) = iv_b.
    WHILE lv_b <> 0.
      DATA(lv_t) = lv_a MOD lv_b.
      lv_a = lv_b.
      lv_b = lv_t.
    ENDWHILE.
    rv_val = lv_a.
  ENDMETHOD.

  METHOD guess_check.
    rv_msg = COND #( WHEN iv_guess < iv_target THEN 'higher'
                     WHEN iv_guess > iv_target THEN 'lower'
                     ELSE 'correct' ).
  ENDMETHOD.

  METHOD min_max.
    ev_min = it_nums[ 1 ].
    ev_max = it_nums[ 1 ].
    LOOP AT it_nums INTO DATA(lv_x).
      IF lv_x < ev_min. ev_min = lv_x. ENDIF.
      IF lv_x > ev_max. ev_max = lv_x. ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD char_freq.
    DATA(lv_i) = 0.
    WHILE lv_i < strlen( iv_s ).
      DATA(lv_ch) = CONV c( iv_s+lv_i(1) ).
      READ TABLE rt_freq ASSIGNING FIELD-SYMBOL(<ls_f>) WITH KEY ch = lv_ch.
      IF sy-subrc = 0.
        <ls_f>-count = <ls_f>-count + 1.
      ELSE.
        APPEND VALUE ty_freq( ch = lv_ch count = 1 ) TO rt_freq.
      ENDIF.
      lv_i = lv_i + 1.
    ENDWHILE.
  ENDMETHOD.

  METHOD c_to_f.
    rv_f = ( iv_c * '1.8' ) + 32.
  ENDMETHOD.

  METHOD even_or_odd.
    rv_msg = COND #( WHEN iv_n MOD 2 = 0 THEN 'even' ELSE 'odd' ).
  ENDMETHOD.

  METHOD calc.
    CASE iv_op.
      WHEN '+'. rv_res = iv_a + iv_b.
      WHEN '-'. rv_res = iv_a - iv_b.
      WHEN '*'. rv_res = iv_a * iv_b.
      WHEN '/'. IF iv_b <> 0. rv_res = iv_a / iv_b. ENDIF.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  WRITE: / 'Answer:', lcl_syntax42=>answer42( ),
         / 'Prime(17):', lcl_syntax42=>is_prime( 17 ),
         / 'Fact(6):', lcl_syntax42=>factorial( 6 ),
         / 'Bin(101010):', lcl_syntax42=>bin_to_dec( '101010' ),
         / 'GCD(42,30):', lcl_syntax42=>gcd( iv_a = 42 iv_b = 30 ),
         / 'Even(42):', lcl_syntax42=>even_or_odd( 42 ).
