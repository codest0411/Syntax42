DECLARE @score INT = 6 * 7;
DECLARE @nums TABLE (val INT);
INSERT INTO @nums (val) VALUES (5), (1), (9), (3), (7), (2);

CREATE OR ALTER FUNCTION dbo.IsPrime(@n INT)
RETURNS BIT
AS
BEGIN
    IF @n < 2 RETURN 0;
    DECLARE @d INT = 2;
    WHILE @d * @d <= @n
    BEGIN
        IF @n % @d = 0 RETURN 0;
        SET @d += 1;
    END
    RETURN 1;
END;
GO

CREATE OR ALTER FUNCTION dbo.Gcd(@a INT, @b INT)
RETURNS INT
AS
BEGIN
    WHILE @b <> 0
    BEGIN
        DECLARE @t INT = @a % @b;
        SET @a = @b;
        SET @b = @t;
    END
    RETURN @a;
END;
GO

WITH Fib(idx, a, b) AS (
    SELECT 0, 0, 1
    UNION ALL
    SELECT idx + 1, b, a + b FROM Fib WHERE idx < 7
)
SELECT
    @score AS Score,
    (SELECT MAX(a) FROM Fib) AS Fib7,
    dbo.IsPrime(29) AS Prime29,
    CASE WHEN LOWER('RaceCar') = REVERSE(LOWER('RaceCar')) THEN 1 ELSE 0 END AS IsPalindrome,
    REVERSE('syntax42') AS Reversed,
    dbo.Gcd(42, 30) AS GcdVal,
    CASE WHEN 35 < @score THEN 'higher' WHEN 35 > @score THEN 'lower' ELSE 'correct' END AS GuessHint,
    (SELECT MIN(val) FROM @nums) AS MinVal,
    (SELECT MAX(val) FROM @nums) AS MaxVal,
    100.0 * 9.0 / 5.0 + 32.0 AS TempF,
    CASE WHEN @score % 2 = 0 THEN 'even' ELSE 'odd' END AS Parity,
    84 / 2 AS CalcDiv;
