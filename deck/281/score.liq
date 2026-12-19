# Syntax42 - Liquidsoap

settings.log.stdout.set(true)

def multiply(a, b) = a * b end

def fibonacci(n) =
  a = ref(0)
  b = ref(1)
  out = ref([])
  for _ = 1 to n do
    out := list.append(out(), [a()])
    nxt = a() + b()
    a := b()
    b := nxt
  end
  out()
end

def is_prime(n) =
  if n < 2 then false
  else
    ok = ref(true)
    d = ref(2)
    while d() * d() <= n and ok() do
      if n mod d() == 0 then ok := false end
      d := d() + 1
    end
    ok()
  end
end

def rev_str(s) =
  out = ref("")
  for i = string.length(s) - 1 downto 0 do
    out := "#{out()}#{string.sub(s, start=i, length=1)}"
  end
  out()
end

def is_palindrome(s) =
  lower = string.case(lower=true, s)
  lower == rev_str(lower)
end

def factorial(n) =
  res = ref(1)
  for i = 2 to n do res := res() * i end
  res()
end

def bin_to_dec(bits) =
  acc = ref(0)
  for i = 0 to string.length(bits) - 1 do
    bit = string.sub(bits, start=i, length=1) == "1" ? 1 : 0
    acc := acc() * 2 + bit
  end
  acc()
end

def sort_nums(xs) =
  list.sort(fun (a, b) -> a - b, xs)
end

def gcd(a, b) =
  x = ref(a)
  y = ref(b)
  while y() != 0 do
    t = x() mod y()
    x := y()
    y := t
  end
  x()
end

def guess_check(target, guess) =
  if guess < target then "higher"
  elsif guess > target then "lower"
  else "correct"
  end
end

def min_max(xs) =
  sorted = sort_nums(xs)
  (list.hd(sorted), list.last(sorted))
end

def c_to_f(c) = c * 9.0 / 5.0 + 32.0 end
def f_to_c(f) = (f - 32.0) * 5.0 / 9.0 end
def even_or_odd(n) = n mod 2 == 0 ? "even" : "odd" end

def calc(a, op, b) =
  if op == "+" then a + b
  elsif op == "-" then a - b
  elsif op == "*" then a * b
  elsif op == "/" and b != 0.0 then a / b
  else 0.0
  end
end

print("mul=#{multiply(6, 7)} prime=#{is_prime(17)} pal=#{is_palindrome("racecar")} fact=#{factorial(6)}")
print("rev=#{rev_str("syntax")} bin=#{bin_to_dec("101010")} gcd=#{gcd(42, 18)} guess=#{guess_check(42, 30)}")
print("temp=#{c_to_f(100.0)} parity=#{even_or_odd(42)} calc=#{calc(6.0, "*", 7.0)}")
