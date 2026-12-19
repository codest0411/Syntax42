WITH 6 * 7 AS answer,
     [9, 2, 7, 4, 1] AS nums,
     "radar" AS word,
     "101010" AS bits,
     100.0 AS tempC,
     29 AS primeCand,
     42 AS target,
     40 AS guess

WITH answer, nums, word, bits, tempC, primeCand, target, guess,
     reduce(s = {a: 0, b: 1, seq: []}, _ IN range(0, 7) |
       {a: s.b, b: s.a + s.b, seq: s.seq + [s.a]}) AS fibState,
     reduce(acc = 1, i IN range(2, 6) | acc * i) AS factorial6,
     reduce(acc = 0, ch IN split(bits, "") | acc * 2 + CASE ch WHEN "1" THEN 1 ELSE 0 END) AS binDec,
     reduce(mn = nums[0], x IN nums | CASE WHEN x < mn THEN x ELSE mn END) AS minVal,
     reduce(mx = nums[0], x IN nums | CASE WHEN x > mx THEN x ELSE mx END) AS maxVal,
     reduce(rev = "", i IN range(size(word) - 1, 0, -1) | rev + substring(word, i, 1)) AS revWord,
     none(d IN range(2, toInteger(sqrt(primeCand))) WHERE primeCand % d = 0) AS isPrime

MATCH (p:Player)
WHERE p.score = answer
RETURN
  answer,
  fibState.seq AS fibonacci,
  isPrime,
  (word = revWord) AS isPalindrome,
  factorial6,
  binDec,
  CASE WHEN guess < target THEN "higher" WHEN guess > target THEN "lower" ELSE "correct" END AS guessResult,
  minVal,
  maxVal,
  tempC * 9.0 / 5.0 + 32.0 AS tempF,
  CASE answer % 2 WHEN 0 THEN "even" ELSE "odd" END AS parity,
  p.name AS player;
