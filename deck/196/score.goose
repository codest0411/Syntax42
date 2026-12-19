fn answer(): i32 {
    return 6 * 7;
}

fn fibonacci(n: i32): i32[>..] {
    var seq: i32[>..] = [];
    var a = 0;
    var b = 1;
    for i in n {
        seq.push(a);
        let nxt = a + b;
        a = b;
        b = nxt;
    }
    return seq;
}

fn is_prime(n: i32): bool {
    if n < 2 { return false; }
    var d = 2;
    while d * d <= n {
        if n % d == 0 { return false; }
        d += 1;
    }
    return true;
}

fn reverse_bytes(s: u8[>..]): u8[>..] {
    var out: u8[>..] = [];
    var i = s.len();
    while i > 0 {
        i -= 1;
        out.push(s[i]);
    }
    return out;
}

fn is_palindrome(s: u8[>..]): bool {
    let rev = reverse_bytes(s);
    for i in s.len() {
        if s[i] != rev[i] { return false; }
    }
    return true;
}

fn factorial(n: i32): i32 {
    var acc = 1;
    var i = 2;
    while i <= n { acc *= i; i += 1; }
    return acc;
}

fn bin_to_dec(bits: u8[>..]): i32 {
    var acc = 0;
    for ch in bits {
        acc = acc * 2 + (if ch == '1' { 1 } else { 0 });
    }
    return acc;
}

fn sort_nums(arr: mut i32[>..]) {
    for i in arr.len() {
        for j in (i + 1)..arr.len() {
            if arr[j] < arr[i] {
                let t = arr[i]; arr[i] = arr[j]; arr[j] = t;
            }
        }
    }
}

fn gcd(a_in: i32, b_in: i32): i32 {
    var a = a_in; var b = b_in;
    while b != 0 { let t = a % b; a = b; b = t; }
    return a;
}

fn guess_check(secret: i32, guess: i32): i32 {
    if guess < secret { return -1; }
    if guess > secret { return 1; }
    return 0;
}

fn min_max(arr: i32[>..]): (i32, i32) {
    var lo = arr[0]; var hi = arr[0];
    for v in arr {
        if v < lo { lo = v; }
        if v > hi { hi = v; }
    }
    return (lo, hi);
}

fn char_freq(s: u8[>..]): i32[256] {
    var counts: i32[256] = [];
    for ch in s { counts[ch] += 1; }
    return counts;
}

fn c_to_f(c: f64): f64 { return c * 9.0 / 5.0 + 32.0; }
fn f_to_c(f: f64): f64 { return (f - 32.0) * 5.0 / 9.0; }
fn is_even(n: i32): bool { return n % 2 == 0; }

fn calc(op: u8, a: f64, b: f64): f64 {
    if op == '+' { return a + b; }
    if op == '-' { return a - b; }
    if op == '*' { return a * b; }
    if op == '/' && b != 0.0 { return a / b; }
    return 0.0;
}
