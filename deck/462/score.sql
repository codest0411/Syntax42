CREATE OR REPLACE FUNCTION s42_is_prime(n INTEGER)
RETURNS SMALLINT
LANGUAGE SQL
DETERMINISTIC
CONTAINS SQL
BEGIN
    DECLARE d INTEGER DEFAULT 2;
    IF n < 2 THEN
        RETURN 0;
    END IF;
    WHILE d * d <= n DO
        IF MOD(n, d) = 0 THEN
            RETURN 0;
        END IF;
        SET d = d + 1;
    END WHILE;
    RETURN 1;
END;

CREATE OR REPLACE FUNCTION s42_factorial(n INTEGER)
RETURNS BIGINT
LANGUAGE SQL
DETERMINISTIC
CONTAINS SQL
BEGIN
    DECLARE acc BIGINT DEFAULT 1;
    DECLARE i INTEGER DEFAULT 2;
    WHILE i <= n DO
        SET acc = acc * i;
        SET i = i + 1;
    END WHILE;
    RETURN acc;
END;

CREATE OR REPLACE FUNCTION s42_gcd(a INTEGER, b INTEGER)
RETURNS INTEGER
LANGUAGE SQL
DETERMINISTIC
CONTAINS SQL
BEGIN
    DECLARE x INTEGER DEFAULT a;
    DECLARE y INTEGER DEFAULT b;
    DECLARE t INTEGER;
    WHILE y <> 0 DO
        SET t = MOD(x, y);
        SET x = y;
        SET y = t;
    END WHILE;
    RETURN x;
END;

CREATE OR REPLACE FUNCTION s42_calc(a DOUBLE, op CHAR(1), b DOUBLE)
RETURNS DOUBLE
LANGUAGE SQL
DETERMINISTIC
CONTAINS SQL
BEGIN
    RETURN CASE op
        WHEN '+' THEN a + b
        WHEN '-' THEN a - b
        WHEN '*' THEN a * b
        WHEN '/' THEN CASE WHEN b = 0 THEN NULL ELSE a / b END
        ELSE NULL
    END;
END;

WITH fib(idx, a, b) AS (
    VALUES (0, 0, 1)
    UNION ALL
    SELECT idx + 1, b, a + b FROM fib WHERE idx < 7
),
nums(n) AS (
    VALUES (5), (1), (9), (3), (7), (2)
)
SELECT
    6 * 7 AS score,
    (SELECT MAX(a) FROM fib) AS fib_7,
    s42_is_prime(29) AS prime_29,
    s42_factorial(6) AS fact_6,
    s42_gcd(42, 30) AS gcd_val,
    (SELECT MIN(n) FROM nums) AS min_val,
    (SELECT MAX(n) FROM nums) AS max_val,
    CASE WHEN 35 < 42 THEN 'higher' WHEN 35 > 42 THEN 'lower' ELSE 'correct' END AS guess_hint,
    100.0 * 9.0 / 5.0 + 32.0 AS temp_f,
    CASE WHEN MOD(42, 2) = 0 THEN 'even' ELSE 'odd' END AS parity,
    s42_calc(84, '/', 2) AS calc_val
FROM SYSIBM.SYSDUMMY1;
