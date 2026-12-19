use std::collections::BTreeMap;

fn fibonacci(n: usize) -> Vec<u64> {
    let mut seq = Vec::with_capacity(n);
    let (mut a, mut b) = (0, 1);
    for _ in 0..n {
        seq.push(a);
        (a, b) = (b, a + b);
    }
    seq
}

fn is_prime(n: u64) -> bool {
    n >= 2 && (2..).take_while(|d| d * d <= n).all(|d| n % d != 0)
}

fn reverse_string(s: &str) -> String {
    s.chars().rev().collect()
}

fn is_palindrome(s: &str) -> bool {
    let clean: String = s.chars().flat_map(|c| c.to_lowercase()).collect();
    clean == reverse_string(&clean)
}

fn factorial(n: u64) -> u64 {
    (1..=n).product()
}

fn bin_to_dec(bits: &str) -> u64 {
    bits.chars().fold(0, |acc, c| acc * 2 + if c == '1' { 1 } else { 0 })
}

fn sort_nums(mut xs: Vec<i32>) -> Vec<i32> {
    for i in 1..xs.len() {
        let mut j = i;
        while j > 0 && xs[j - 1] > xs[j] {
            xs.swap(j - 1, j);
            j -= 1;
        }
    }
    xs
}

fn gcd(mut a: u64, mut b: u64) -> u64 {
    while b != 0 {
        (a, b) = (b, a % b);
    }
    a
}

fn guess_check(guess: i32, secret: i32) -> &'static str {
    if guess < secret { "higher" } else if guess > secret { "lower" } else { "correct" }
}

fn min_max(xs: &[i32]) -> Option<(i32, i32)> {
    let first = *xs.first()?;
    Some(xs.iter().fold((first, first), |(lo, hi), &x| (lo.min(x), hi.max(x))))
}

fn char_freq(s: &str) -> BTreeMap<char, usize> {
    let mut map = BTreeMap::new();
    for ch in s.chars() {
        *map.entry(ch).or_insert(0) += 1;
    }
    map
}

fn c_to_f(c: f64) -> f64 { c * 9.0 / 5.0 + 32.0 }
fn f_to_c(f: f64) -> f64 { (f - 32.0) * 5.0 / 9.0 }
fn even_or_odd(n: i64) -> &'static str { if n % 2 == 0 { "even" } else { "odd" } }

fn calc(a: f64, op: char, b: f64) -> Option<f64> {
    match op {
        '+' => Some(a + b),
        '-' => Some(a - b),
        '*' => Some(a * b),
        '/' if b != 0.0 => Some(a / b),
        _ => None,
    }
}

fn main() {
    let score = 6 * 7;
    let nums = vec![5, 1, 9, 3, 7, 2];
    println!("score={} fib={:?} prime={} pal={}", score, fibonacci(8), is_prime(29), is_palindrome("RaceCar"));
    println!("fact={} rev={} bin={}", factorial(6), reverse_string("syntax42"), bin_to_dec("101010"));
    println!("sort={:?} gcd={} guess={}", sort_nums(nums.clone()), gcd(42, 30), guess_check(35, score));
    println!("minmax={:?} freq={:?}", min_max(&nums), char_freq("syntax42"));
    println!("temp=({:.1},{:.1}) parity={} calc={:?}", c_to_f(100.0), f_to_c(212.0), even_or_odd(42), calc(84.0, '/', 2.0));
}
