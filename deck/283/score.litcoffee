# Syntax42 in Literate CoffeeScript

This Literate CoffeeScript document implements all 15 Syntax42 challenges.
Indented blocks below are executable CoffeeScript.

    multiply = (a, b) -> a * b

    fibonacci = (n) ->
      out = []
      [a, b] = [0, 1]
      for _ in [0...n]
        out.push a
        [a, b] = [b, a + b]
      out

    isPrime = (n) ->
      return false if n < 2
      d = 2
      while d * d <= n
        return false if n % d is 0
        d++
      true

    revStr = (s) -> s.split('').reverse().join('')

    isPalindrome = (s) ->
      lower = s.toLowerCase()
      lower is revStr lower

    factorial = (n) ->
      res = 1
      res *= i for i in [2..n] by 1 when n >= 2
      res

    binToDec = (bits) ->
      acc = 0
      acc = acc * 2 + (if ch is '1' then 1 else 0) for ch in bits
      acc

    sortNums = (xs) ->
      arr = xs[..]
      for i in [1...arr.length] by 1 when arr.length > 1
        key = arr[i]
        j = i - 1
        while j >= 0 and arr[j] > key
          arr[j + 1] = arr[j]
          j--
        arr[j + 1] = key
      arr

    gcd = (a, b) ->
      [a, b] = [b, a % b] while b isnt 0
      a

    guessCheck = (target, guess) ->
      if guess < target then 'higher'
      else if guess > target then 'lower'
      else 'correct'

    minMax = (xs) -> [Math.min(xs...), Math.max(xs...)]

    charFreq = (s) ->
      counts = {}
      counts[ch] = (counts[ch] ? 0) + 1 for ch in s
      counts

    cToF = (c) -> c * 9 / 5 + 32
    fToC = (f) -> (f - 32) * 5 / 9
    evenOrOdd = (n) -> if n % 2 is 0 then 'even' else 'odd'

    calc = (a, op, b) ->
      switch op
        when '+' then a + b
        when '-' then a - b
        when '*' then a * b
        when '/' then (if b is 0 then NaN else a / b)
        else throw new Error "Unsupported operator: #{op}"

    console.log
      mul: multiply 6, 7
      fib: fibonacci 7
      prime17: isPrime 17
      palin: isPalindrome 'racecar'
      fact6: factorial 6
      rev: revStr 'syntax'
      bin: binToDec '101010'
      sorted: sortNums [5, 1, 4, 2, 8]
      gcd: gcd 42, 18
      guess: guessCheck 42, 30
      minMax: minMax [9, 2, 7, 4]
      freq: charFreq 'banana'
      temp: [cToF(100), fToC(212)]
      parity: evenOrOdd 42
      calc: calc 6, '*', 7
