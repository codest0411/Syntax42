def answer42()
  return 6 * 7
end

def fibonacci(count)
  var seq = []
  var a = 0
  var b = 1
  for i: 0..count - 1
    seq.push(a)
    var nxt = a + b
    a = b
    b = nxt
  end
  return seq
end

def is_prime(n)
  if n < 2 return false end
  var d = 2
  while d * d <= n
    if n % d == 0 return false end
    d += 1
  end
  return true
end

def reverse_str(text)
  var out = ""
  var i = size(text) - 1
  while i >= 0
    out += text[i]
    i -= 1
  end
  return out
end

def is_palindrome(text)
  return text == reverse_str(text)
end

def factorial(n)
  var acc = 1
  for i: 2..n
    acc *= i
  end
  return acc
end

def bin_to_dec(bits)
  var val = 0
  for i: 0..size(bits) - 1
    val = val * 2 + (bits[i] == "1" ? 1 : 0)
  end
  return val
end

def sort_list(items)
  var arr = items.copy()
  var n = size(arr)
  for i: 0..n - 2
    for j: 0..n - i - 2
      if arr[j] > arr[j + 1]
        var tmp = arr[j]
        arr[j] = arr[j + 1]
        arr[j + 1] = tmp
      end
    end
  end
  return arr
end

def gcd(a, b)
  while b != 0
    var t = a % b
    a = b
    b = t
  end
  return a
end

def guess_check(guess, target)
  if guess < target return "higher"
  elif guess > target return "lower"
  else return "correct"
  end
end

def min_max(items)
  var lo = items[0]
  var hi = items[0]
  for x: items
    if x < lo lo = x end
    if x > hi hi = x end
  end
  return [lo, hi]
end

def char_frequency(text)
  var counts = {}
  for i: 0..size(text) - 1
    var ch = text[i]
    counts[ch] = counts.find(ch, 0) + 1
  end
  return counts
end

def c_to_f(c) return (c * 9.0 / 5.0) + 32.0 end
def even_or_odd(n) return n % 2 == 0 ? "even" : "odd" end

def calculate(a, b, op)
  if op == "+" return a + b
  elif op == "-" return a - b
  elif op == "*" return a * b
  elif op == "/" && b != 0 return a / b
  end
  return nil
end

var nums = [42, 7, 19, 3, 25]
print(answer42(), fibonacci(8), is_prime(17), is_palindrome("racecar"), factorial(6))
print(bin_to_dec("101010"), sort_list(nums), gcd(42, 30), min_max(nums), char_frequency("banana"))
