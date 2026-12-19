DECLARE
  TYPE num_tab IS TABLE OF NUMBER;
  TYPE freq_map IS TABLE OF PLS_INTEGER INDEX BY VARCHAR2(1);
  v_nums num_tab := num_tab(9, 2, 7, 4, 1);
  v_freq freq_map;
  v_lo NUMBER; v_hi NUMBER; v_tmp NUMBER;

  FUNCTION fib(n PLS_INTEGER) RETURN NUMBER IS
    a NUMBER := 0; b NUMBER := 1; t NUMBER;
  BEGIN
    FOR i IN 1 .. n LOOP t := a + b; a := b; b := t; END LOOP;
    RETURN a;
  END;

  FUNCTION is_prime(n PLS_INTEGER) RETURN BOOLEAN IS
    d PLS_INTEGER := 2;
  BEGIN
    IF n < 2 THEN RETURN FALSE; END IF;
    WHILE d * d <= n LOOP
      IF MOD(n, d) = 0 THEN RETURN FALSE; END IF;
      d := d + 1;
    END LOOP;
    RETURN TRUE;
  END;

  FUNCTION rev_str(s VARCHAR2) RETURN VARCHAR2 IS
    r VARCHAR2(200) := '';
  BEGIN
    FOR i IN REVERSE 1 .. LENGTH(s) LOOP r := r || SUBSTR(s, i, 1); END LOOP;
    RETURN r;
  END;

  FUNCTION fact(n PLS_INTEGER) RETURN NUMBER IS
    r NUMBER := 1;
  BEGIN
    FOR i IN 2 .. n LOOP r := r * i; END LOOP;
    RETURN r;
  END;

  FUNCTION bin_to_dec(b VARCHAR2) RETURN NUMBER IS
    v NUMBER := 0;
  BEGIN
    FOR i IN 1 .. LENGTH(b) LOOP v := v * 2 + TO_NUMBER(SUBSTR(b, i, 1)); END LOOP;
    RETURN v;
  END;

  FUNCTION gcd(a PLS_INTEGER, b PLS_INTEGER) RETURN PLS_INTEGER IS
    x PLS_INTEGER := a; y PLS_INTEGER := b; t PLS_INTEGER;
  BEGIN
    WHILE y <> 0 LOOP t := MOD(x, y); x := y; y := t; END LOOP;
    RETURN x;
  END;

  FUNCTION guess_check(g NUMBER, tgt NUMBER) RETURN VARCHAR2 IS
  BEGIN
    RETURN CASE WHEN g < tgt THEN 'higher' WHEN g > tgt THEN 'lower' ELSE 'correct' END;
  END;

  FUNCTION calc(a NUMBER, b NUMBER, op VARCHAR2) RETURN NUMBER IS
  BEGIN
    RETURN CASE op WHEN '+' THEN a + b WHEN '-' THEN a - b WHEN '*' THEN a * b
                   WHEN '/' THEN CASE WHEN b <> 0 THEN a / b END END;
  END;
BEGIN
  FOR i IN 1 .. v_nums.COUNT - 1 LOOP
    FOR j IN i + 1 .. v_nums.COUNT LOOP
      IF v_nums(j) < v_nums(i) THEN v_tmp := v_nums(i); v_nums(i) := v_nums(j); v_nums(j) := v_tmp; END IF;
    END LOOP;
  END LOOP;
  v_lo := v_nums(1); v_hi := v_nums(v_nums.COUNT);
  FOR i IN 1 .. LENGTH('syntax42') LOOP
    DECLARE ch VARCHAR2(1) := SUBSTR('syntax42', i, 1);
    BEGIN v_freq(ch) := CASE WHEN v_freq.EXISTS(ch) THEN v_freq(ch) + 1 ELSE 1 END; END;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('score=' || (6 * 7) || ' fib=' || fib(10) || ' prime=' || CASE WHEN is_prime(29) THEN 'true' ELSE 'false' END);
  DBMS_OUTPUT.PUT_LINE('pal=' || CASE WHEN 'radar' = rev_str('radar') THEN 'true' ELSE 'false' END || ' fact=' || fact(6));
  DBMS_OUTPUT.PUT_LINE('bin=' || bin_to_dec('101010') || ' gcd=' || gcd(48, 18) || ' guess=' || guess_check(40, 42));
  DBMS_OUTPUT.PUT_LINE('min=' || v_lo || ' max=' || v_hi || ' c2f=' || (100 * 9 / 5 + 32) || ' calc=' || calc(21, 2, '*'));
  DBMS_OUTPUT.PUT_LINE('parity=' || CASE WHEN MOD(42, 2) = 0 THEN 'even' ELSE 'odd' END || ' freq_4=' || v_freq('4'));
END;
/
