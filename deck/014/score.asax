<%@ Application Language="C#" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="System.Linq" %>

<script runat="server">
    void Application_Start(object sender, EventArgs e)
    {
        Application["Answer42"] = 6 * 7;
        Application["Fib8"] = Fibonacci(8);
        Application["Prime17"] = IsPrime(17);
        Application["Palindrome"] = IsPalindrome("Racecar");
        Application["Fact6"] = Factorial(6);
        Application["Bin42"] = BinaryToDecimal("101010");
        Application["Gcd"] = Gcd(42, 30);
    }

    void Session_Start(object sender, EventArgs e)
    {
        Session["GuessHint"] = GuessCheck(30, 42);
        Session["TempF"] = CelsiusToFahrenheit(25.0);
        Session["Parity"] = EvenOrOdd(42);
    }

    void Application_Error(object sender, EventArgs e)
    {
        Server.ClearError();
    }

    private static int Fibonacci(int n)
    {
        int a = 0, b = 1;
        for (int i = 0; i < n; i++) { int t = a + b; a = b; b = t; }
        return a;
    }

    private static bool IsPrime(int n)
    {
        if (n < 2) return false;
        for (int d = 2; d * d <= n; d++)
            if (n % d == 0) return false;
        return true;
    }

    private static string ReverseString(string s) => new string(s.Reverse().ToArray());
    private static bool IsPalindrome(string s) =>
        s.Equals(ReverseString(s), StringComparison.OrdinalIgnoreCase);

    private static long Factorial(int n) =>
        n <= 1 ? 1 : Enumerable.Range(2, n - 1).Aggregate(1L, (a, b) => a * b);

    private static int BinaryToDecimal(string bits) => Convert.ToInt32(bits, 2);

    private static int Gcd(int a, int b) => b == 0 ? a : Gcd(b, a % b);

    private static string GuessCheck(int guess, int target) =>
        guess < target ? "higher" : guess > target ? "lower" : "correct";

    private static double CelsiusToFahrenheit(double c) => (c * 9.0 / 5.0) + 32.0;

    private static string EvenOrOdd(int n) => (n % 2 == 0) ? "even" : "odd";
</script>
