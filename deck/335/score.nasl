include("compat.inc");

if (description)
{
  script_id(42001);
  script_version("1.0");
  script_name(english:"Syntax42 Diagnostic Check");
  script_category(ACT_GATHER_INFO);
  script_family(english:"Misc.");
  exit(0);
}

function answer() { return 6 * 7; }

function fib(n) {
  local_var a, b, i, t;
  a = 0; b = 1;
  for (i = 0; i < n; i++) { t = a + b; a = b; b = t; }
  return a;
}

function is_prime(n) {
  local_var d;
  if (n < 2) return FALSE;
  for (d = 2; d * d <= n; d++) if ((n % d) == 0) return FALSE;
  return TRUE;
}

function reverse_str(s) {
  local_var i, out;
  out = "";
  for (i = strlen(s) - 1; i >= 0; i--) out += s[i];
  return out;
}

function is_palindrome(s) { return s == reverse_str(s); }

function factorial(n) {
  local_var i, r;
  r = 1;
  for (i = 2; i <= n; i++) r *= i;
  return r;
}

function bin_to_dec(bits) {
  local_var i, acc;
  acc = 0;
  for (i = 0; i < strlen(bits); i++) acc = acc * 2 + int(bits[i]);
  return acc;
}

function gcd(a, b) {
  local_var t;
  while (b != 0) { t = a % b; a = b; b = t; }
  return a;
}

function guess_check(secret, guess) {
  if (guess < secret) return "higher";
  if (guess > secret) return "lower";
  return "correct";
}

function c_to_f(c) { return (c * 9) / 5 + 32; }
function is_even(n) { return (n % 2) == 0; }

function calc(a, b, op) {
  if (op == "+") return a + b;
  if (op == "-") return a - b;
  if (op == "*") return a * b;
  if (op == "/" && b != 0) return a / b;
  return NULL;
}

nums = make_list(9, 3, 7, 1, 5);
sorted = sort(nums);
report = string(
  "42=", answer(), " fib=", fib(10), " prime=", is_prime(17),
  " pal=", is_palindrome("radar"), " fact=", factorial(6),
  " rev=", reverse_str("NASL"), " bin=", bin_to_dec("101010"),
  " gcd=", gcd(84, 30), " guess=", guess_check(42, 40),
  " minmax=", sorted[0], "/", sorted[max_index(sorted)],
  " 25C=", c_to_f(25), "F even=", is_even(42), " calc=", calc(6, 7, "*")
);
display(report, "\n");
security_note(port:0, extra:report);
