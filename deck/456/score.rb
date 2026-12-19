SCORE = 6 * 7

def fibonacci(n)
  a, b = 0, 1
  Array.new(n) { a.tap { a, b = b, a + b } }
end

def prime?(n)
  return false if n < 2
  (2..Integer.sqrt(n)).none? { |d| (n % d).zero? }
end

def palindrome?(text)
  clean = text.downcase
  clean == clean.reverse
end

def factorial(n)
  (1..n).reduce(1, :*)
end

def reverse_string(text)
  text.reverse
end

def bin_to_dec(bits)
  bits.chars.reduce(0) { |acc, ch| acc * 2 + (ch == "1" ? 1 : 0) }
end

def quick_sort(arr)
  return arr if arr.length <= 1
  pivot = arr[0]
  left, right = arr[1..].partition { |x| x < pivot }
  quick_sort(left) + [pivot] + quick_sort(right)
end

def gcd(a, b)
  b.zero? ? a : gcd(b, a % b)
end

def guess_check(guess, secret = SCORE)
  case guess <=> secret
  when -1 then "higher"
  when 1 then "lower"
  else "correct"
  end
end

def array_min_max(arr)
  arr.minmax
end

def char_frequency(text)
  text.each_char.tally
end

def c_to_f(c) = c * 9.0 / 5.0 + 32.0
def f_to_c(f) = (f - 32.0) * 5.0 / 9.0
def even_or_odd(n) = n.even? ? "even" : "odd"

def calculate(a, op, b)
  case op
  when "+" then a + b
  when "-" then a - b
  when "*" then a * b
  when "/" then b.zero? ? nil : a.to_f / b
  end
end

nums = [5, 1, 9, 3, 7, 2]
puts "score=#{SCORE} fib=#{fibonacci(8)} prime=#{prime?(29)} pal=#{palindrome?('RaceCar')}"
puts "fact=#{factorial(6)} rev=#{reverse_string('syntax42')} bin=#{bin_to_dec('101010')}"
puts "sort=#{quick_sort(nums)} gcd=#{gcd(42, 30)} guess=#{guess_check(35)}"
puts "minmax=#{array_min_max(nums)} freq=#{char_frequency('syntax42')}"
puts "temp=#{[c_to_f(100), f_to_c(212)]} parity=#{even_or_odd(42)} calc=#{calculate(84, '/', 2)}"
