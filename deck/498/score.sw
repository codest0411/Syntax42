script;

fn fibonacci(n: u64) -> Vec<u64> {
    let mut seq = Vec::new();
    let mut a = 0;
    let mut b = 1;
    let mut i = 0;
    while i < n {
        seq.push(a);
        let next = a + b;
        a = b;
        b = next;
        i += 1;
    }
    seq
}

fn is_prime(n: u64) -> bool {
    if n < 2 { return false; }
    let mut d = 2;
    while d * d <= n {
        if n % d == 0 { return false; }
        d += 1;
    }
    true
}

fn factorial(n: u64) -> u64 {
    let mut acc = 1;
    let mut i = 2;
    while i <= n { acc *= i; i += 1; }
    acc
}

fn gcd(mut a: u64, mut b: u64) -> u64 {
    while b != 0 {
        let t = a % b;
        a = b;
        b = t;
    }
    a
}

fn guess_check(guess: u64, secret: u64) -> str[7] {
    if guess < secret { "higher " }
    else if guess > secret { "lower  " }
    else { "correct" }
}

fn sort_nums(mut xs: Vec<u64>) -> Vec<u64> {
    let mut i = 1;
    while i < xs.len() {
        let key = xs.get(i).unwrap();
        let mut j = i;
        while j > 0 && xs.get(j - 1).unwrap() > key {
            xs.set(j, xs.get(j - 1).unwrap());
            j -= 1;
        }
        xs.set(j, key);
        i += 1;
    }
    xs
}

fn min_max(xs: Vec<u64>) -> (u64, u64) {
    let mut lo = xs.get(0).unwrap();
    let mut hi = lo;
    let mut i = 1;
    while i < xs.len() {
        let v = xs.get(i).unwrap();
        if v < lo { lo = v; }
        if v > hi { hi = v; }
        i += 1;
    }
    (lo, hi)
}

fn c_to_f(c: u64) -> u64 { (c * 9) / 5 + 32 }
fn is_even(n: u64) -> bool { n % 2 == 0 }

fn calc(a: u64, op: u8, b: u64) -> Option<u64> {
    match op {
        0 => Some(a + b),
        1 => Some(a - b),
        2 => Some(a * b),
        3 => if b == 0 { None } else { Some(a / b) },
        _ => None,
    }
}

fn main() -> u64 {
    let score = 6 * 7;
    let mut nums = Vec::new();
    nums.push(5); nums.push(1); nums.push(9); nums.push(3); nums.push(7);
    let _sorted = sort_nums(nums);
    let (_lo, _hi) = min_max(_sorted);
    let _ = (fibonacci(8), is_prime(29), factorial(6), gcd(42, 30), guess_check(35, score), c_to_f(100), is_even(score));
    calc(84, 3, 2).unwrap()
}
