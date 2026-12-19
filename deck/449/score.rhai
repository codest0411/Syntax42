fn fib(n) {
    let a = 0; let b = 1;
    for i in 0..n { let t = a + b; a = b; b = t; }
    a
}

fn is_prime(n) {
    if n < 2 { return false; }
    let d = 2;
    while d * d <= n {
        if n % d == 0 { return false; }
        d += 1;
    }
    true
}

fn reverse_str(s) {
    let out = "";
    for i in range(s.len() - 1, -1, -1) { out += s[i..i+1]; }
    out
}

fn is_palindrome(s) { s == reverse_str(s) }
fn factorial(n) { let r = 1; for i in 2..=n { r *= i; } r }
fn bin_to_dec(b) { let v = 0; for ch in b.chars() { v = v * 2 + if ch == '1' { 1 } else { 0 }; } v }
fn gcd(a, b) { while b != 0 { let t = a % b; a = b; b = t; } a }
fn guess_check(g, t) { if g < t { "higher" } else if g > t { "lower" } else { "correct" } }

fn min_max(xs) {
    let lo = xs[0]; let hi = xs[0];
    for x in xs { if x < lo { lo = x; } if x > hi { hi = x; } }
    [lo, hi]
}

fn char_freq(s) {
    let m = #{};
    for ch in s.chars() {
        let k = ch.to_string();
        m[k] = if k in m { m[k] + 1 } else { 1 };
    }
    m
}

fn c_to_f(c) { c * 9.0 / 5.0 + 32.0 }
fn f_to_c(f) { (f - 32.0) * 5.0 / 9.0 }
fn even_or_odd(n) { if n % 2 == 0 { "even" } else { "odd" } }

fn calc(a, b, op) {
    switch op {
        "+" => a + b, "-" => a - b, "*" => a * b, "/" => if b != 0.0 { a / b } else { () }
    }
}

let nums = [9, 2, 7, 4, 1];
let mm = min_max(nums);
nums.sort();
let freq = char_freq("syntax42");
print(`score=${6 * 7} fib=${fib(10)} prime=${is_prime(29)} pal=${is_palindrome("radar")}`);
print(`fact=${factorial(6)} rev=${reverse_str("rhai42")} bin=${bin_to_dec("101010")} sorted=${nums}`);
print(`gcd=${gcd(48, 18)} guess=${guess_check(40, 42)} min=${mm[0]} max=${mm[1]} freq4=${freq["4"]}`);
print(`c2f=${c_to_f(100)} f2c=${f_to_c(212)} parity=${even_or_odd(42)} calc=${calc(21.0, 2.0, "*")}`);
