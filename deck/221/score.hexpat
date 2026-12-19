#pragma endian little
import std.io;

struct Syntax42Header {
    char magic[4];
    u32 answer;
    u32 fib_len;
    u32 sample_count;
    float celsius;
    u32 secret;
    u32 guess;
};

fn is_prime(u32 n) {
    if (n < 2) return false;
    for (u32 d = 2, d * d <= n, d = d + 1) {
        if ((n % d) == 0) return false;
    }
    return true;
};

fn factorial(u32 n) {
    u64 acc = 1;
    for (u32 i = 2, i <= n, i = i + 1) acc = acc * i;
    return acc;
};

fn gcd(u32 a, u32 b) {
    while (b != 0) { u32 t = a % b; a = b; b = t; }
    return a;
};

fn guess_check(u32 secret, u32 guess) {
    if (guess < secret) return "higher";
    if (guess > secret) return "lower";
    return "correct";
};

fn c_to_f(float c) { return c * 9.0 / 5.0 + 32.0; };
fn even_or_odd(u32 n) { return (n % 2) == 0 ? "even" : "odd"; };

fn calc(char op, s64 a, s64 b) {
    if (op == '+') return a + b;
    if (op == '-') return a - b;
    if (op == '*') return a * b;
    if (op == '/' && b != 0) return a / b;
    return 0;
};

Syntax42Header hdr @ 0x00;
u32 samples[hdr.sample_count] @ $;

std::print("6*7={} fact6={} prime29={} gcd={}", 6 * 7, factorial(6), is_prime(29), gcd(84, 30));
std::print("guess={} tempF={} parity={}", guess_check(hdr.secret, hdr.guess), c_to_f(hdr.celsius), even_or_odd(6 * 7));
