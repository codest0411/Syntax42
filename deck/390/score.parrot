.HLL 'syntax42'
.namespace ['Syntax42']

.sub 'main' :main
    $I0 = 6 * 7
    print "score="
    say $I0
    $I1 = 'fib'(10)
    print "fib="
    say $I1
    $I2 = 'is_prime'(29)
    print "prime="
    say $I2
    $I3 = 'factorial'(6)
    print "fact="
    say $I3
    $I4 = 'gcd'(48, 18)
    print "gcd="
    say $I4
    $S0 = 'guess_check'(40, 42)
    print "guess="
    say $S0
    $S1 = 'even_or_odd'(42)
    print "parity="
    say $S1
    $N0 = 'c_to_f'(100.0)
    print "c2f="
    say $N0
.end

.sub 'fib'
    .param int n
    .local int a, b, i, t
    a = 0
    b = 1
    i = 0
  loop:
    if i >= n goto done
    t = a + b
    a = b
    b = t
    inc i
    goto loop
  done:
    .return (a)
.end

.sub 'is_prime'
    .param int n
    .local int d, r
    if n < 2 goto not_prime
    d = 2
  loop:
    $I0 = d * d
    if $I0 > n goto is_p
    r = n % d
    if r == 0 goto not_prime
    inc d
    goto loop
  is_p:
    .return (1)
  not_prime:
    .return (0)
.end

.sub 'factorial'
    .param int n
    .local int r, i
    r = 1
    i = 2
  loop:
    if i > n goto done
    r = r * i
    inc i
    goto loop
  done:
    .return (r)
.end

.sub 'gcd'
    .param int a
    .param int b
    .local int t
  loop:
    if b == 0 goto done
    t = a % b
    a = b
    b = t
    goto loop
  done:
    .return (a)
.end

.sub 'guess_check'
    .param int g
    .param int target
    if g < target goto hi
    if g > target goto lo
    .return ('correct')
  hi:
    .return ('higher')
  lo:
    .return ('lower')
.end

.sub 'even_or_odd'
    .param int n
    $I0 = n % 2
    if $I0 == 0 goto ev
    .return ('odd')
  ev:
    .return ('even')
.end

.sub 'c_to_f'
    .param num c
    $N0 = c * 9.0
    $N0 = $N0 / 5.0
    $N0 = $N0 + 32.0
    .return ($N0)
.end
