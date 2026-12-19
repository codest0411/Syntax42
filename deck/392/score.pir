.sub 'main' :main
    $I0 = 6 * 7
    say $I0
    $I1 = fib(10)
    say $I1
    $I2 = is_prime(29)
    say $I2
    $S0 = reverse_str('pir42')
    say $S0
    $I3 = is_palindrome('radar')
    say $I3
    $I4 = factorial(6)
    say $I4
    $I5 = bin_to_dec('101010')
    say $I5
    $I6 = gcd(48, 18)
    say $I6
    $S1 = guess_check(40, 42)
    say $S1
    $N0 = c_to_f(100.0)
    say $N0
    $S2 = even_or_odd(42)
    say $S2
    $N1 = calc(21.0, 2.0, '*')
    say $N1
    demo_array_and_freq()
.end

.sub 'fib'
    .param int n
    .local int a, b, i, t
    a = 0
    b = 1
    i = 0
  lp:
    if i >= n goto done
    t = a + b
    a = b
    b = t
    inc i
    goto lp
  done:
    .return (a)
.end

.sub 'is_prime'
    .param int n
    .local int d, r
    if n < 2 goto nope
    d = 2
  lp:
    $I0 = d * d
    if $I0 > n goto yep
    r = n % d
    if r == 0 goto nope
    inc d
    goto lp
  yep:
    .return (1)
  nope:
    .return (0)
.end

.sub 'reverse_str'
    .param string s
    .local string out, ch
    .local int i
    out = ''
    i = length s
    dec i
  lp:
    if i < 0 goto done
    ch = substr s, i, 1
    out = concat out, ch
    dec i
    goto lp
  done:
    .return (out)
.end

.sub 'is_palindrome'
    .param string s
    $S0 = reverse_str(s)
    if s == $S0 goto yes
    .return (0)
  yes:
    .return (1)
.end

.sub 'factorial'
    .param int n
    .local int r, i
    r = 1
    i = 2
  lp:
    if i > n goto done
    r = r * i
    inc i
    goto lp
  done:
    .return (r)
.end

.sub 'bin_to_dec'
    .param string b
    .local int i, len, v
    .local string ch
    v = 0
    i = 0
    len = length b
  lp:
    if i >= len goto done
    v = v * 2
    ch = substr b, i, 1
    if ch != '1' goto nxt
    inc v
  nxt:
    inc i
    goto lp
  done:
    .return (v)
.end

.sub 'gcd'
    .param int a
    .param int b
    .local int t
  lp:
    if b == 0 goto done
    t = a % b
    a = b
    b = t
    goto lp
  done:
    .return (a)
.end

.sub 'guess_check'
    .param int g
    .param int tgt
    if g < tgt goto hi
    if g > tgt goto lo
    .return ('correct')
  hi:
    .return ('higher')
  lo:
    .return ('lower')
.end

.sub 'c_to_f'
    .param num c
    $N0 = c * 9.0
    $N0 = $N0 / 5.0
    $N0 = $N0 + 32.0
    .return ($N0)
.end

.sub 'even_or_odd'
    .param int n
    $I0 = n % 2
    if $I0 == 0 goto ev
    .return ('odd')
  ev:
    .return ('even')
.end

.sub 'calc'
    .param num a
    .param num b
    .param string op
    if op == '+' goto add_op
    if op == '-' goto sub_op
    if op == '*' goto mul_op
    $N0 = a / b
    .return ($N0)
  add_op:
    $N0 = a + b
    .return ($N0)
  sub_op:
    $N0 = a - b
    .return ($N0)
  mul_op:
    $N0 = a * b
    .return ($N0)
.end

.sub 'demo_array_and_freq'
    .local pmc arr, freq
    arr = new ['ResizableIntegerArray']
    push arr, 9
    push arr, 2
    push arr, 7
    push arr, 4
    push arr, 1
    arr.'sort'()
    $I0 = arr[0]
    $I1 = arr[4]
    print 'min='
    print $I0
    print ' max='
    say $I1
    freq = new ['Hash']
    freq['4'] = 1
    $I2 = freq['4']
    say $I2
.end
