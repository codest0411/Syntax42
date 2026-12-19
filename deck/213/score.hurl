GET https://api.syntax42.example/answer
HTTP 200
[Captures]
secret_answer: jsonpath "$.answer"
[Asserts]
jsonpath "$.answer" == 42
jsonpath "$.parity" == "even"

GET https://api.syntax42.example/fibonacci
[QueryStringParams]
count: 8
HTTP 200
[Asserts]
jsonpath "$.sequence" count == 8
jsonpath "$.sequence[7]" == 13

POST https://api.syntax42.example/challenges/batch
Content-Type: application/json
{
  "primeCandidate": 29,
  "palindromeWord": "racecar",
  "factorialInput": 6,
  "reverseInput": "Syntax42",
  "binary": "101010",
  "numbers": [42, 7, 19, 3, 25],
  "gcdPair": [84, 30],
  "guess": 30,
  "secret": {{secret_answer}},
  "celsius": 20,
  "calc": { "op": "*", "a": 6, "b": 7 }
}
HTTP 200
[Asserts]
jsonpath "$.isPrime" == true
jsonpath "$.isPalindrome" == true
jsonpath "$.factorial" == 720
jsonpath "$.reversed" == "24xatnyS"
jsonpath "$.decimal" == 42
jsonpath "$.sorted[0]" == 3
jsonpath "$.minMax.min" == 3
jsonpath "$.minMax.max" == 42
jsonpath "$.gcd" == 6
jsonpath "$.guessHint" == "higher"
jsonpath "$.fahrenheit" == 68
jsonpath "$.calcResult" == 42
