CREATE KEYSPACE IF NOT EXISTS syntax42
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE syntax42;

CREATE TYPE IF NOT EXISTS bounds (
    min_val int,
    max_val int
);

CREATE TABLE IF NOT EXISTS challenge_scores (
    deck_id text,
    challenge text,
    points int,
    parity text,
    bits text,
    celsius double,
    fahrenheit double,
    tags list<int>,
    char_freq map<text, int>,
    PRIMARY KEY ((deck_id), challenge)
) WITH CLUSTERING ORDER BY (challenge ASC);

CREATE TABLE IF NOT EXISTS sample_series (
    series_id text,
    idx int,
    val int,
    PRIMARY KEY (series_id, idx)
);

CREATE FUNCTION IF NOT EXISTS answer42()
RETURNS NULL ON NULL INPUT
RETURNS int
LANGUAGE java
AS $$ return 6 * 7; $$;

CREATE FUNCTION IF NOT EXISTS is_even(n int)
RETURNS NULL ON NULL INPUT
RETURNS text
LANGUAGE java
AS $$ return (n % 2 == 0) ? "even" : "odd"; $$;

CREATE FUNCTION IF NOT EXISTS c_to_f(c double)
RETURNS NULL ON NULL INPUT
RETURNS double
LANGUAGE java
AS $$ return (c * 9.0 / 5.0) + 32.0; $$;

INSERT INTO challenge_scores (deck_id, challenge, points, parity, bits, celsius, fahrenheit, tags, char_freq)
VALUES ('core', '01_answer', 42, 'even', '101010', 25.0, 77.0, [3, 7, 19, 25, 42], {'a': 3, 'b': 1, 'n': 2});

INSERT INTO sample_series (series_id, idx, val) VALUES ('nums', 0, 42);
INSERT INTO sample_series (series_id, idx, val) VALUES ('nums', 1, 7);
INSERT INTO sample_series (series_id, idx, val) VALUES ('nums', 2, 19);
INSERT INTO sample_series (series_id, idx, val) VALUES ('nums', 3, 3);
INSERT INTO sample_series (series_id, idx, val) VALUES ('nums', 4, 25);

SELECT challenge, points, parity, fahrenheit, tags FROM challenge_scores WHERE deck_id = 'core';
SELECT MIN(val) AS min_val, MAX(val) AS max_val FROM sample_series WHERE series_id = 'nums';
