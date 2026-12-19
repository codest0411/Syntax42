fib <- function(n) {
  a <- 0L; b <- 1L
  for (i in seq_len(n)) { tmp <- a + b; a <- b; b <- tmp }
  a
}

is_prime <- function(n) {
  if (n < 2L) return(FALSE)
  if (n == 2L) return(TRUE)
  all(n %% 2:floor(sqrt(n)) != 0L)
}

reverse_str <- function(s) paste(rev(strsplit(s, "")[[1]]), collapse = "")
is_palindrome <- function(s) s == reverse_str(s)
factorial_n <- function(n) prod(seq_len(n))
bin_to_dec <- function(b) strtoi(b, base = 2L)
sort_nums <- function(x) sort(x)

gcd <- function(a, b) {
  while (b != 0L) { t <- a %% b; a <- b; b <- t }
  a
}

guess_check <- function(g, target) {
  if (g < target) "higher" else if (g > target) "lower" else "correct"
}

min_max <- function(x) c(min(x), max(x))
char_freq <- function(s) table(strsplit(s, "")[[1]])
c_to_f <- function(c) c * 9 / 5 + 32
f_to_c <- function(f) (f - 32) * 5 / 9
even_or_odd <- function(n) ifelse(n %% 2L == 0L, "even", "odd")

calc <- function(a, b, op) {
  switch(op, "+" = a + b, "-" = a - b, "*" = a * b, "/" = if (b != 0) a / b else NA)
}

nums <- c(9L, 2L, 7L, 4L, 1L)
mm <- min_max(nums)
cf <- char_freq("syntax42")
cat(sprintf("score=%d fib=%d prime=%s pal=%s fact=%d\n",
    6L * 7L, fib(10L), is_prime(29L), is_palindrome("radar"), factorial_n(6L)))
cat(sprintf("rev=%s bin=%d sorted=%s gcd=%d guess=%s\n",
    reverse_str("rlang"), bin_to_dec("101010"), paste(sort_nums(nums), collapse = ","), gcd(48L, 18L), guess_check(40L, 42L)))
cat(sprintf("min=%d max=%d freq4=%d c2f=%.1f f2c=%.1f parity=%s calc=%.1f\n",
    mm[1], mm[2], cf[["4"]], c_to_f(100), f_to_c(212), even_or_odd(42L), calc(21, 2, "*")))
