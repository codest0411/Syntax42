<%@ page contentType="text/html;charset=UTF-8" %>
<%!
  int fib(int n) {
    int a = 0, b = 1;
    for (int i = 0; i < n; i++) { int nxt = a + b; a = b; b = nxt; }
    return a;
  }
  boolean isPrime(int n) {
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++) if (n % d == 0) return false;
    return true;
  }
  int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }
  String guessCheck(int s, int g) { return g < s ? "higher" : (g > s ? "lower" : "correct"); }
%>
<html>
  <head><title>Syntax42 GSP</title></head>
  <body>
    <g:set var="answer" value="${6 * 7}" />
    <g:set var="nums" value="${[42, 7, 19, 3, 25].sort()}" />
    <g:set var="word" value="racecar" />
    <h1>Answer: ${answer}</h1>
    <p>Fib: <g:each in="${0..7}" var="i">${fib(i)} </g:each></p>
    <p>Prime(29): ${isPrime(29)} | Palindrome: ${word == word.reverse()}</p>
    <p>Factorial(6): ${(1..6).inject(1) { acc, v -> acc * v }} | Bin: ${Integer.parseInt('101010', 2)}</p>
    <p>Sorted: ${nums} | Min/Max: ${nums.min()} / ${nums.max()}</p>
    <p>GCD(84,30): ${gcd(84, 30)} | Guess(30): ${guessCheck(answer, 30)}</p>
    <p>20C = ${20 * 9 / 5 + 32}F | Parity:
      <g:if test="${answer % 2 == 0}">even</g:if>
      <g:else>odd</g:else>
    </p>
    <p>Freq: ${'syntax42'.toList().countBy { it }}</p>
  </body>
</html>
