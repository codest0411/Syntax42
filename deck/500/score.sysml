package Syntax42 {
    private import ScalarValues::*;

    attribute targetScore : Integer = 6 * 7;

    calc def Factorial {
        in n : Integer;
        return result : Integer = if n <= 1 ? 1 else n * Factorial(n - 1);
    }

    calc def Gcd {
        in a : Integer;
        in b : Integer;
        return result : Integer = if b == 0 ? a else Gcd(b, a % b);
    }

    calc def CelsiusToFahrenheit {
        in celsius : Real;
        return fahrenheit : Real = celsius * 9.0 / 5.0 + 32.0;
    }

    calc def FahrenheitToCelsius {
        in fahrenheit : Real;
        return celsius : Real = (fahrenheit - 32.0) * 5.0 / 9.0;
    }

    calc def EvenOrOdd {
        in n : Integer;
        return parity : String = if n % 2 == 0 ? "even" : "odd";
    }

    calc def GuessCheck {
        in guess : Integer;
        in secret : Integer = 42;
        return hint : String =
            if guess < secret ? "higher"
            else if guess > secret ? "lower"
            else "correct";
    }

    calc def Calculate {
        in a : Real;
        in op : String;
        in b : Real;
        return res : Real =
            if op == "+" ? a + b
            else if op == "-" ? a - b
            else if op == "*" ? a * b
            else a / b;
    }

    requirement def ScoreIs42 {
        attribute actualScore : Integer = targetScore;
        require constraint { actualScore == 42 }
    }

    part def ChallengeRunner {
        attribute score : Integer = targetScore;
        attribute fact6 : Integer = Factorial(6);
        attribute gcd42_30 : Integer = Gcd(42, 30);
        attribute boilingF : Real = CelsiusToFahrenheit(100.0);
        attribute parity42 : String = EvenOrOdd(score);
        attribute hint : String = GuessCheck(35, score);
        attribute calcResult : Real = Calculate(84.0, "/", 2.0);
        satisfy ScoreIs42;
    }
}
