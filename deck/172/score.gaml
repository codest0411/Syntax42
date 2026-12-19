model syntax42

global {
  int answer <- 6 * 7;

  init {
    create challenger number: 1;
  }
}

species challenger {
  int fib(int n) {
    int a <- 0; int b <- 1;
    loop times: n { int nxt <- a + b; a <- b; b <- nxt; }
    return a;
  }

  bool is_prime(int n) {
    if (n < 2) { return false; }
    int d <- 2;
    loop while: d * d <= n {
      if ((n mod d) = 0) { return false; }
      d <- d + 1;
    }
    return true;
  }

  string reverse_str(string s) {
    string out <- "";
    loop i from: length(s) - 1 to: 0 step: -1 { out <- out + (s at i); }
    return out;
  }

  bool is_palindrome(string s) { return s = reverse_str(s); }

  int factorial(int n) {
    int acc <- 1;
    loop i from: 2 to: n { acc <- acc * i; }
    return acc;
  }

  int bin_to_dec(string bits) {
    int acc <- 0;
    loop i from: 0 to: length(bits) - 1 {
      acc <- acc * 2 + ((bits at i) = "1" ? 1 : 0);
    }
    return acc;
  }

  int gcd(int a, int b) {
    int x <- a; int y <- b;
    loop while: y != 0 { int t <- x mod y; x <- y; y <- t; }
    return x;
  }

  string guess_check(int secret, int g) {
    if (g < secret) { return "higher"; }
    else if (g > secret) { return "lower"; }
    return "correct";
  }

  float c_to_f(float c) { return c * 9.0 / 5.0 + 32.0; }
  float f_to_c(float f) { return (f - 32.0) * 5.0 / 9.0; }
  string even_or_odd(int n) { return (n mod 2) = 0 ? "even" : "odd"; }

  reflex report {
    list<int> nums <- [42, 7, 19, 3, 25] sort_by (each);
    map<string, int> freq <- [];
    write "Answer=" + answer + " MinMax=" + first(nums) + "/" + last(nums);
  }
}

experiment run_syntax42 type: gui {}
