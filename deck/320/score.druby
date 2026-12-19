import java.util.Arrays
import java.util.HashMap

def answer:int
  6 * 7
end

def fib(n:int):int
  a = 0; b = 1; i = 0
  while i < n
    t = a + b; a = b; b = t; i += 1
  end
  a
end

def is_prime(n:int):boolean
  return false if n < 2
  d = 2
  while d * d <= n
    return false if n % d == 0
    d += 1
  end
  true
end

def reverse_str(s:String):String
  StringBuilder.new(s).reverse.toString
end

def is_palindrome(s:String):boolean
  s.equals(reverse_str(s))
end

def factorial(n:int):long
  r = long(1); i = 2
  while i <= n
    r *= i; i += 1
  end
  r
end

def bin_to_dec(bits:String):int
  acc = 0; i = 0
  while i < bits.length
    acc = acc * 2 + (bits.charAt(i) == 49 ? 1 : 0); i += 1
  end
  acc
end

def sort_ints(arr:int[]):int[]
  copy = Arrays.copyOf(arr, arr.length)
  Arrays.sort(copy)
  copy
end

def gcd(a:int, b:int):int
  while b != 0
    t = a % b; a = b; b = t
  end
  a < 0 ? -a : a
end

def guess_check(secret:int, guess:int):String
  return "higher" if guess < secret
  return "lower" if guess > secret
  "correct"
end

def min_max(arr:int[]):int[]
  mn = arr[0]; mx = arr[0]; i = 1
  while i < arr.length
    mn = arr[i] if arr[i] < mn
    mx = arr[i] if arr[i] > mx
    i += 1
  end
  out = int[2]; out[0] = mn; out[1] = mx; out
end

def char_freq(s:String):HashMap
  counts = HashMap.new; i = 0
  while i < s.length
    k = String.valueOf(s.charAt(i))
    cur = counts.containsKey(k) ? Integer(counts.get(k)).intValue : 0
    counts.put(k, Integer.valueOf(cur + 1))
    i += 1
  end
  counts
end

def c_to_f(c:double):double; c * 9.0 / 5.0 + 32.0; end
def f_to_c(f:double):double; (f - 32.0) * 5.0 / 9.0; end
def is_even(n:int):boolean; (n % 2) == 0; end

def calc(a:double, b:double, op:String):double
  return a + b if op.equals("+")
  return a - b if op.equals("-")
  return a * b if op.equals("*")
  (op.equals("/") && b != 0.0) ? a / b : 0.0
end

nums = int[5]; nums[0] = 9; nums[1] = 3; nums[2] = 7; nums[3] = 1; nums[4] = 5
mm = min_max(nums)
puts "#{answer} #{fib(10)} #{is_prime(17)} #{is_palindrome('radar')} #{factorial(6)}"
puts "#{reverse_str('Mirah')} #{bin_to_dec('101010')} #{Arrays.toString(sort_ints(nums))} #{gcd(84, 30)}"
puts "#{guess_check(42, 40)} #{mm[0]}/#{mm[1]} #{char_freq('mirah')} #{c_to_f(25.0)} #{is_even(42)} #{calc(6.0, 7.0, '*')}"
