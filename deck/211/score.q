CREATE TABLE IF NOT EXISTS syntax42_inputs (
    id INT,
    val INT,
    word STRING,
    bits STRING,
    celsius DOUBLE,
    guess INT,
    op STRING,
    lhs DOUBLE,
    rhs DOUBLE
)
STORED AS PARQUET;

SELECT
    6 * 7 AS answer_42,
    word,
    reverse(word) AS reversed_word,
    word = reverse(word) AS is_palindrome,
    CAST(conv(bits, 2, 10) AS INT) AS bin_to_dec,
    celsius * 9.0 / 5.0 + 32.0 AS temp_fahrenheit,
    CASE WHEN val % 2 = 0 THEN 'even' ELSE 'odd' END AS parity,
    CASE
        WHEN guess < 42 THEN 'higher'
        WHEN guess > 42 THEN 'lower'
        ELSE 'correct'
    END AS guess_hint,
    CASE op
        WHEN '+' THEN lhs + rhs
        WHEN '-' THEN lhs - rhs
        WHEN '*' THEN lhs * rhs
        WHEN '/' THEN IF(rhs != 0, lhs / rhs, NULL)
    END AS calc_result
FROM syntax42_inputs
SORT BY val ASC;

SELECT
    MIN(val) AS min_val,
    MAX(val) AS max_val,
    COLLECT_LIST(val) AS all_vals
FROM syntax42_inputs;

SELECT
    ch,
    COUNT(*) AS freq
FROM (SELECT word FROM syntax42_inputs LIMIT 1) t
LATERAL VIEW EXPLODE(SPLIT(word, '')) e AS ch
WHERE ch != ''
GROUP BY ch
ORDER BY ch ASC;
