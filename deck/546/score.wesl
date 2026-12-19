@if(enable_constants)
const SCORE: u32 = 6u * 7u;
@if(!enable_constants)
const SCORE: u32 = 42u;

struct Syntax42Out {
    score: u32,
    fib7: u32,
    prime29: u32,
    fact5: u32,
    gcd_val: u32,
    guess_hint: i32,
    c2f: f32,
    is_even: u32,
    calc_res: i32,
}

@group(0) @binding(0) var<storage, read_write> out_buf: Syntax42Out;

fn fibonacci(n: u32) -> u32 {
    var a: u32 = 0u;
    var b: u32 = 1u;
    if (n == 0u) { return 0u; }
    for (var i: u32 = 2u; i <= n; i = i + 1u) {
        let t = a + b; a = b; b = t;
    }
    return b;
}

fn is_prime(n: u32) -> u32 {
    if (n < 2u) { return 0u; }
    for (var d: u32 = 2u; d * d <= n; d = d + 1u) {
        if (n % d == 0u) { return 0u; }
    }
    return 1u;
}

fn factorial(n: u32) -> u32 {
    var acc: u32 = 1u;
    for (var i: u32 = 2u; i <= n; i = i + 1u) { acc = acc * i; }
    return acc;
}

fn gcd(a_in: u32, b_in: u32) -> u32 {
    var a = a_in; var b = b_in;
    while (b != 0u) { let t = a % b; a = b; b = t; }
    return a;
}

fn guess_check(secret: i32, guess: i32) -> i32 {
    return select(select(0, -1, guess > secret), 1, guess < secret);
}

fn c_to_f(c: f32) -> f32 { return c * 9.0 / 5.0 + 32.0; }

fn calc(a: i32, b: i32, op: u32) -> i32 {
    switch (op) {
        case 0u: { return a + b; }
        case 1u: { return a - b; }
        case 2u: { return a * b; }
        case 3u: { return select(0, a / b, b != 0); }
        default: { return 0; }
    }
}

@compute @workgroup_size(1)
fn main() {
    out_buf.score = SCORE;
    out_buf.fib7 = fibonacci(7u);
    out_buf.prime29 = is_prime(29u);
    out_buf.fact5 = factorial(5u);
    out_buf.gcd_val = gcd(42u, 30u);
    out_buf.guess_hint = guess_check(42, 30);
    out_buf.c2f = c_to_f(100.0);
    out_buf.is_even = select(0u, 1u, (42u & 1u) == 0u);
    out_buf.calc_res = calc(6, 7, 2u);
}
