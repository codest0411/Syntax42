use core::byte_array::ByteArrayTrait;
use core::dict::Felt252Dict;

fn answer() -> felt252 { 6 * 7 }

fn fib(n: u32) -> Array<u64> {
    let mut res = array![];
    let (mut a, mut b, mut i) = (0_u64, 1_u64, 0_u32);
    while i < n {
        res.append(a);
        let next = a + b;
        a = b;
        b = next;
        i += 1;
    };
    res
}

fn is_prime(n: u32) -> bool {
    if n < 2 { return false; }
    let mut d = 2_u32;
    while d * d <= n {
        if n % d == 0 { return false; }
        d += 1;
    };
    true
}

fn reverse_str(s: @ByteArray) -> ByteArray {
    let mut out: ByteArray = "";
    let mut i = s.len();
    while i > 0 {
        i -= 1;
        out.append_byte(s.at(i).unwrap());
    };
    out
}

fn is_palindrome(s: @ByteArray) -> bool {
    let len = s.len();
    let mut i = 0_usize;
    while i < len / 2 {
        if s.at(i) != s.at(len - 1 - i) { return false; }
        i += 1;
    };
    true
}

fn factorial(n: u64) -> u64 {
    let (mut acc, mut i) = (1_u64, 2_u64);
    while i <= n { acc *= i; i += 1; };
    acc
}

fn bin_to_dec(bits: @ByteArray) -> u64 {
    let (mut val, mut i) = (0_u64, 0_usize);
    while i < bits.len() {
        val = val * 2 + if bits.at(i).unwrap() == '1' { 1 } else { 0 };
        i += 1;
    };
    val
}

fn sort_arr(mut a: Array<i32>) -> Array<i32> {
    let mut vals: Array<i32> = array![];
    while let Option::Some(v) = a.pop_front() {
        let mut inserted = false;
        let mut next: Array<i32> = array![];
        for cur in vals.span() {
            if !inserted && v < *cur { next.append(v); inserted = true; }
            next.append(*cur);
        };
        if !inserted { next.append(v); }
        vals = next;
    };
    vals
}

fn gcd(mut a: u64, mut b: u64) -> u64 {
    while b != 0 { let t = a % b; a = b; b = t; };
    a
}

fn guess(target: i32, g: i32) -> ByteArray {
    if g < target { "higher" } else if g > target { "lower" } else { "correct" }
}

fn min_max(a: Span<i32>) -> (i32, i32) {
    let (mut mn, mut mx, mut i) = (*a[0], *a[0], 1_usize);
    while i < a.len() {
        let v = *a[i];
        if v < mn { mn = v; }
        if v > mx { mx = v; }
        i += 1;
    };
    (mn, mx)
}

fn char_freq(s: @ByteArray) -> Felt252Dict<u32> {
    let mut freq: Felt252Dict<u32> = Default::default();
    let mut i = 0_usize;
    while i < s.len() {
        let k: felt252 = s.at(i).unwrap().into();
        freq.insert(k, freq.get(k) + 1);
        i += 1;
    };
    freq
}

fn c_to_f(c: i32) -> i32 { c * 9 / 5 + 32 }
fn f_to_c(f: i32) -> i32 { (f - 32) * 5 / 9 }
fn even_odd(n: i32) -> ByteArray { if n % 2 == 0 { "even" } else { "odd" } }

fn calc(op: u8, a: i32, b: i32) -> i32 {
    if op == '+' { a + b } else if op == '-' { a - b }
    else if op == '*' { a * b } else if op == '/' && b != 0 { a / b } else { 0 }
}
