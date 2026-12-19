CREATE OR REPLACE FUNCTION s42_fib(n INT) RETURNS INT LANGUAGE plpgsql AS $$
DECLARE a INT := 0; b INT := 1; t INT;
BEGIN
  FOR i IN 1..n LOOP t := a + b; a := b; b := t; END LOOP;
  RETURN a;
END $$;

CREATE OR REPLACE FUNCTION s42_is_prime(n INT) RETURNS BOOLEAN LANGUAGE plpgsql AS $$
DECLARE d INT := 2;
BEGIN
  IF n < 2 THEN RETURN FALSE; END IF;
  WHILE d * d <= n LOOP
    IF n % d = 0 THEN RETURN FALSE; END IF;
    d := d + 1;
  END LOOP;
  RETURN TRUE;
END $$;

CREATE OR REPLACE FUNCTION s42_bin_to_dec(b TEXT) RETURNS INT LANGUAGE plpgsql AS $$
DECLARE v INT := 0; i INT;
BEGIN
  FOR i IN 1..length(b) LOOP v := v * 2 + substr(b, i, 1)::INT; END LOOP;
  RETURN v;
END $$;

CREATE OR REPLACE FUNCTION s42_gcd(a INT, b INT) RETURNS INT LANGUAGE plpgsql AS $$
DECLARE t INT;
BEGIN
  WHILE b <> 0 LOOP t := a % b; a := b; b := t; END LOOP;
  RETURN a;
END $$;

CREATE OR REPLACE FUNCTION s42_calc(a NUMERIC, b NUMERIC, op TEXT) RETURNS NUMERIC LANGUAGE plpgsql AS $$
BEGIN
  RETURN CASE op WHEN '+' THEN a + b WHEN '-' THEN a - b WHEN '*' THEN a * b
                 WHEN '/' THEN NULLIF(a / NULLIF(b, 0), NULL) END;
END $$;

DO $$
DECLARE
  arr INT[] := ARRAY[9, 2, 7, 4, 1];
  i INT; j INT; tmp INT; fact BIGINT := 1;
  freq JSONB := '{}'::JSONB; ch TEXT;
  guess INT := 40; target INT := 42; c NUMERIC := 100;
BEGIN
  FOR k IN 2..6 LOOP fact := fact * k; END LOOP;
  FOR i IN 1..array_length(arr, 1) - 1 LOOP
    FOR j IN i + 1..array_length(arr, 1) LOOP
      IF arr[j] < arr[i] THEN tmp := arr[i]; arr[i] := arr[j]; arr[j] := tmp; END IF;
    END LOOP;
  END LOOP;
  FOREACH ch IN ARRAY regexp_split_to_array('syntax42', '') LOOP
    freq := jsonb_set(freq, ARRAY[ch], to_jsonb(COALESCE((freq->>ch)::INT, 0) + 1));
  END LOOP;
  RAISE NOTICE 'score=% fib=% prime=% pal=% fact=% rev=%',
    6 * 7, s42_fib(10), s42_is_prime(29), ('level' = reverse('level')), fact, reverse('pgsql');
  RAISE NOTICE 'bin=% sorted=% gcd=% guess=% min=% max=%',
    s42_bin_to_dec('101010'), arr, s42_gcd(48, 18),
    CASE WHEN guess < target THEN 'higher' WHEN guess > target THEN 'lower' ELSE 'correct' END,
    arr[1], arr[array_length(arr, 1)];
  RAISE NOTICE 'freq=% c2f=% parity=% calc=%',
    freq, (c * 9 / 5 + 32), CASE WHEN 42 % 2 = 0 THEN 'even' ELSE 'odd' END, s42_calc(21, 2, '*');
END $$;
