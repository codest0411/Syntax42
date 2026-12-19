Feature: Syntax42 Language Challenges
  Verify arithmetic, number theory, strings, collections, and conversions.

  Background:
    Given the universal answer is 6 * 7

  Scenario: Core answer and parity
    Then the computed answer should be 42
    And 42 should be classified as "even"
    And 7 should be classified as "odd"

  Scenario: Fibonacci, factorial, and GCD
    When I generate the first 8 Fibonacci numbers
    Then the sequence should be "[0, 1, 1, 2, 3, 5, 8, 13]"
    When I compute the factorial of 6
    Then the factorial result should be 720
    When I compute the GCD of 84 and 30
    Then the GCD result should be 6

  Scenario Outline: Prime number checker
    When I check if <number> is prime
    Then the prime result should be <expected>

    Examples:
      | number | expected |
      | 29     | true     |
      | 42     | false    |

  Scenario Outline: Palindrome, reverse, and binary conversion
    When I reverse "<input>"
    Then the reversed string should be "<reversed>"
    And "<input>" palindrome status should be <palindrome>
    When I convert binary "101010" to decimal
    Then the decimal value should be 42

    Examples:
      | input    | reversed | palindrome |
      | racecar  | racecar  | true       |
      | Syntax42 | 24xatnyS | false      |

  Scenario: Sorting, min/max, character frequency, temperature, guess, and calculator
    When I sort the list [42, 7, 19, 3, 25]
    Then the sorted list should be [3, 7, 19, 25, 42]
    And the minimum should be 3 and the maximum should be 42
    When I count character frequencies in "syntax42"
    Then the count for "4" should be 1
    When I convert 20 Celsius to Fahrenheit
    Then the temperature should be 68 Fahrenheit
    When I guess 30 against secret 42
    Then the hint should be "higher"
    When I calculate 6 "*" 7
    Then the calculator result should be 42
