use "collections"

actor Main
  new create(env: Env) =>
    let nums: Array[I64] = [9; 2; 7; 4; 1]
    (let lo, let hi) = min_max(nums)
    let sorted = Sort[Array[I64], I64](nums.clone())
    let freq = char_freq("syntax42")
    env.out.print("score=" + (6 * 7).string() + " fib=" + fib(10).string() + " prime=" + is_prime(29).string())
    env.out.print("pal=" + is_palindrome("radar").string() + " fact=" + factorial(6).string() + " rev=" + reverse_str("pony42"))
    env.out.print("bin=" + bin_to_dec("101010").string() + " sorted0=" + try sorted(0)?.string() else "?" end + " gcd=" + gcd(48, 18).string())
    env.out.print("guess=" + guess_check(40, 42) + " min=" + lo.string() + " max=" + hi.string() + " freq4=" + freq.get_or_else('4', 0).string())
    env.out.print("c2f=" + c_to_f(100).string() + " parity=" + even_or_odd(42) + " calc=" + calc(21, 2, "*").string())

  fun fib(n: USize): USize =>
    var a: USize = 0
    var b: USize = 1
    for i in Range(0, n) do (a, b) = (b, a + b) end
    a

  fun is_prime(n: USize): Bool =>
    if n < 2 then return false end
    var d: USize = 2
    while (d * d) <= n do
      if (n % d) == 0 then return false end
      d = d + 1
    end
    true

  fun reverse_str(s: String): String => s.clone().>reverse_in_place()
  fun is_palindrome(s: String): Bool => s == reverse_str(s)

  fun factorial(n: U64): U64 =>
    var r: U64 = 1
    for i in Range[U64](2, n + 1) do r = r * i end
    r

  fun bin_to_dec(b: String): U64 =>
    var v: U64 = 0
    for ch in b.values() do v = (v * 2) + if ch == '1' then 1 else 0 end end
    v

  fun gcd(a: U64, b: U64): U64 => if b == 0 then a else gcd(b, a % b) end

  fun guess_check(g: I64, t: I64): String =>
    if g < t then "higher" elseif g > t then "lower" else "correct" end

  fun min_max(xs: Array[I64]): (I64, I64) =>
    var lo = I64.max_value()
    var hi = I64.min_value()
    for x in xs.values() do
      if x < lo then lo = x end
      if x > hi then hi = x end
    end
    (lo, hi)

  fun char_freq(s: String): Map[U8, USize] =>
    let m = Map[U8, USize]
    for ch in s.values() do m(ch) = m.get_or_else(ch, 0) + 1 end
    m

  fun c_to_f(c: F64): F64 => (c * 9.0 / 5.0) + 32.0
  fun even_or_odd(n: I64): String => if (n % 2) == 0 then "even" else "odd" end

  fun calc(a: F64, b: F64, op: String): F64 =>
    match op
    | "+" => a + b
    | "-" => a - b
    | "*" => a * b
    | "/" => if b != 0 then a / b else 0 end
    else 0
    end
