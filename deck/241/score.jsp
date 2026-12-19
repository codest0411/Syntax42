<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Arrays, java.util.LinkedHashMap, java.util.Map" %>
<%!
  public int multiply(int a, int b) { return a * b; }

  public int[] fibonacci(int n) {
    int[] seq = new int[n];
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) {
      seq[i] = a;
      int nxt = a + b;
      a = b;
      b = nxt;
    }
    return seq;
  }

  public boolean isPrime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) {
      if (n % d == 0) return false;
    }
    return true;
  }

  public String reverseString(String s) {
    return new StringBuilder(s).reverse().toString();
  }

  public boolean isPalindrome(String s) {
    String lower = s.toLowerCase();
    return lower.equals(reverseString(lower));
  }

  public long factorial(int n) {
    long res = 1;
    for (int i = 2; i <= n; i++) res *= i;
    return res;
  }

  public int gcd(int a, int b) {
    while (b != 0) { int t = a % b; a = b; b = t; }
    return a;
  }

  public String evenOrOdd(int n) { return (n % 2 == 0) ? "even" : "odd"; }
  public double cToF(double c) { return c * 9.0 / 5.0 + 32.0; }
%>
<!DOCTYPE html>
<html>
<head><title>Syntax42 JSP Report</title></head>
<body>
  <h1>Syntax42 Challenges</h1>
  <ul>
    <li>6 * 7 = <%= multiply(6, 7) %></li>
    <li>Fibonacci(7) = <%= Arrays.toString(fibonacci(7)) %></li>
    <li>Prime(17) = <%= isPrime(17) %></li>
    <li>Palindrome("racecar") = <%= isPalindrome("racecar") %></li>
    <li>Factorial(6) = <%= factorial(6) %></li>
    <li>Reverse("syntax") = <%= reverseString("syntax") %></li>
    <li>Binary "101010" = <%= Integer.parseInt("101010", 2) %></li>
    <li>GCD(42, 18) = <%= gcd(42, 18) %></li>
    <li>100 C in F = <%= cToF(100.0) %></li>
    <li>42 is <%= evenOrOdd(42) %></li>
  </ul>
</body>
</html>
