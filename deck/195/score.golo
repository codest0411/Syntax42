module syntax42

function answer = -> 6 * 7

function fibonacci = |n| {
  let seq = list[]
  var a = 0
  var b = 1
  for (var i = 0, i < n, i = i + 1) {
    seq: append(a)
    let nxt = a + b
    a = b
    b = nxt
  }
  return seq
}

function isPrime = |n| {
  if n < 2 { return false }
  for (var d = 2, d * d <= n, d = d + 1) {
    if (n % d) == 0 { return false }
  }
  return true
}

function reverseStr = |s| {
  var out = ""
  for (var i = s: length() - 1, i >= 0, i = i - 1) {
    out = out + s: charAt(i)
  }
  return out
}

function isPalindrome = |s| -> s == reverseStr(s)

function factorial = |n| {
  var acc = 1
  for (var i = 2, i <= n, i = i + 1) { acc = acc * i }
  return acc
}

function binToDec = |bits| {
  var acc = 0
  for (var i = 0, i < bits: length(), i = i + 1) {
    acc = acc * 2 + (if bits: charAt(i) == '1' { 1 } else { 0 })
  }
  return acc
}

function sortNums = |xs| -> xs: sorted()

function gcd = |a, b| {
  var x = a; var y = b
  while y != 0 {
    let t = x % y; x = y; y = t
  }
  return x
}

function guessCheck = |secret, guess| -> match {
  when guess < secret then "higher"
  when guess > secret then "lower"
  otherwise "correct"
}

function minMax = |xs| -> list[xs: min(), xs: max()]

function charFreq = |s| {
  let freq = map[]
  for (var i = 0, i < s: length(), i = i + 1) {
    let ch = s: substring(i, i + 1)
    freq: put(ch, (freq: get(ch) orIfNull 0) + 1)
  }
  return freq
}

function cToF = |c| -> c * 9.0 / 5.0 + 32.0
function fToC = |f| -> (f - 32.0) * 5.0 / 9.0
function evenOrOdd = |n| -> if (n % 2) == 0 { "even" } else { "odd" }

function calc = |op, a, b| -> match {
  when op == "+" then a + b
  when op == "-" then a - b
  when op == "*" then a * b
  when op == "/" then a / b
  otherwise 0
}

function main = |args| {
  println(answer() + " " + gcd(84, 30) + " " + evenOrOdd(42))
}
