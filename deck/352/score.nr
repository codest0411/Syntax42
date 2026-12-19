fn answer() -> u32 { 6 * 7 }

fn fib(n: u32) -> u32 {
    let mut a: u32 = 0;
    let mut b: u32 = 1;
    for i in 0..20 {
        if i < n { let t = a + b; a = b; b = t; }
    }
    a
}

fn is_prime(n: u32) -> bool {
    let mut ok = n >= 2;
    for d in 2..32 {
        if (d * d <= n) & (n % d == 0) { ok = false; }
    }
    ok
}

fn reverse_bytes<let N: u32>(s: [u8; N]) -> [u8; N] {
    let mut out = [0; N];
    for i in 0..N { out[i] = s[N - 1 - i]; }
    out
}

fn is_palindrome<let N: u32>(s: [u8; N]) -> bool {
    let rev = reverse_bytes(s);
    let mut eq = true;
    for i in 0..N { if s[i] != rev[i] { eq = false; } }
    eq
}

fn factorial(n: u32) -> u32 {
    let mut r: u32 = 1;
    for i in 2..13 { if i <= n { r *= i; } }
    r
}

fn bin_to_dec<let N: u32>(bits: [u8; N]) -> u32 {
    let mut acc: u32 = 0;
    for i in 0..N { acc = acc * 2 + if bits[i] == 49 { 1 } else { 0 }; }
    acc
}

fn sort_arr<let N: u32>(mut arr: [u32; N]) -> [u32; N] {
    for i in 0..N {
        for j in 0..(N - 1) {
            if (j < N - 1 - i) & (arr[j] > arr[j + 1]) {
                let t = arr[j]; arr[j] = arr[j + 1]; arr[j + 1] = t;
            }
        }
    }
    arr
}

fn gcd(mut a: u32, mut b: u32) -> u32 {
    for _ in 0..32 {
        if b != 0 { let t = a % b; a = b; b = t; }
    }
    a
}

fn guess_check(secret: u32, guess: u32) -> i8 {
    if guess < secret { 1 } else if guess > secret { -1 } else { 0 }
}

fn min_max<let N: u32>(arr: [u32; N]) -> (u32, u32) {
    let mut mn = arr[0]; let mut mx = arr[0];
    for i in 1..N {
        if arr[i] < mn { mn = arr[i]; }
        if arr[i] > mx { mx = arr[i]; }
    }
    (mn, mx)
}

fn char_freq<let N: u32>(s: [u8; N], target: u8) -> u32 {
    let mut count: u32 = 0;
    for i in 0..N { if s[i] == target { count += 1; } }
    count
}

fn c_to_f(c: u32) -> u32 { (c * 9) / 5 + 32 }
fn f_to_c(f: u32) -> u32 { ((f - 32) * 5) / 9 }
fn is_even(n: u32) -> bool { n % 2 == 0 }

fn calc(a: u32, b: u32, op: u8) -> u32 {
    if op == 43 { a + b } else if op == 45 { a - b }
    else if op == 42 { a * b } else { a / b }
}

fn main(secret: u32, guess: pub u32) -> pub u32 {
    assert(answer() == 42);
    assert(fib(10) == 55);
    assert(is_prime(17));
    assert(is_palindrome("radar".as_bytes()));
    assert(factorial(6) == 720);
    assert(bin_to_dec("101010".as_bytes()) == 42);
    let sorted = sort_arr([9, 3, 7, 1, 5]);
    let (mn, mx) = min_max(sorted);
    assert((mn == 1) & (mx == 9) & (gcd(84, 30) == 6));
    assert((char_freq("noir".as_bytes(), 110) == 1) & (c_to_f(25) == 77) & (f_to_c(77) == 25));
    assert(is_even(42) & (calc(6, 7, 42) == 42));
    let _ = guess_check(secret, guess);
    answer()
}
