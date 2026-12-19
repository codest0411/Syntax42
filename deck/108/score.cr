def answer : Int32
  6 * 7
end

def fib(n : Int32) : Array(Int64)
  seq = [] of Int64
  a, b = 0_i64, 1_i64
  n.times do
    seq << a
    a, b = b, a + b
  end
  seq
end

def prime?(n : Int32) : Bool
  return false if n < 2
  d = 2
  while d * d <= n
    return false if n % d == 0
    d += 1
  end
  true
end

def reverse_str(s : String) : String
  s.reverse
end

def palindrome?(s : String) : Bool
  s == s.reverse
end

def factorial(n : Int32) : Int64
  (2..n).reduce(1_i64) { |acc, i| acc * i }
end

def bin_to_dec(bits : String) : Int32
  bits.to_i(2)
end

def sort_nums(arr : Array(Int32)) : Array(Int32)
  arr.sort
end

def gcd(a : Int32, b : Int32) : Int32
  a.gcd(b)
end

def guess_check(target : Int32, g : Int32) : String
  g < target ? "higher" : (g > target ? "lower" : "correct")
end

def min_max(arr : Array(Int32)) : Tuple(Int32, Int32)
  arr.minmax
end

def char_freq(s : String) : Hash(Char, Int32)
  s.chars.tally
end

def c_to_f(c : Float64) : Float64
  c * 9.0 / 5.0 + 32.0
end

def f_to_c(f : Float64) : Float64
  (f - 32.0) * 5.0 / 9.0
end

def even_or_odd(n : Int32) : String
  n.even? ? "even" : "odd"
end

def calc(op : String, a : Float64, b : Float64) : Float64?
  case op
  when "+" then a + b
  when "-" then a - b
  when "*" then a * b
  when "/" then b.zero? ? nil : a / b
  end
end

nums = [9, 2, 7, 4, 1]
puts "42=#{answer} fib=#{fib(8)} prime=#{prime?(29)} pal=#{palindrome?("radar")}"
puts "fact=#{factorial(6)} rev=#{reverse_str("hello")} bin=#{bin_to_dec("101010")}"
puts "sort=#{sort_nums(nums)} gcd=#{gcd(84, 30)} guess=#{guess_check(42, 42)}"
puts "minmax=#{min_max(nums)} freq=#{char_freq("syntax42")} f=#{c_to_f(100)} parity=#{even_or_odd(42)} calc=#{calc("*", 6, 7)}"
