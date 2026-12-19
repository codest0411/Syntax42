-- Syntax42 challenges in Apache Pig Latin
games = LOAD 'scores.tsv' USING PigStorage('\t') AS (player:chararray, points:int, guess:int, temp_c:double, word:chararray);

evaluated = FOREACH games GENERATE
    player,
    points * 7 AS score,
    (points * 7 % 2 == 0 ? 'even' : 'odd') AS parity,
    (guess < 42 ? 'higher' : (guess > 42 ? 'lower' : 'correct')) AS guess_hint,
    temp_c * 9.0 / 5.0 + 32.0 AS temp_f,
    word;

winners = FILTER evaluated BY score == 42;
sorted_games = ORDER evaluated BY score DESC;

grouped_all = GROUP evaluated ALL;
score_bounds = FOREACH grouped_all GENERATE
    MIN(evaluated.score) AS min_score,
    MAX(evaluated.score) AS max_score,
    COUNT(evaluated) AS total_games;

tokens = FOREACH games GENERATE FLATTEN(TOKENIZE(word)) AS tok;
tok_groups = GROUP tokens BY tok;
tok_freq = FOREACH tok_groups GENERATE group AS token, COUNT(tokens) AS freq;

DUMP winners;
DUMP sorted_games;
DUMP score_bounds;
DUMP tok_freq;
