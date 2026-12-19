|%
++  score  (mul 6 7)
++  fib
  |=  n=@ud
  ^-  (list @ud)
  =/  i=@ud  0
  =/  a=@ud  0
  =/  b=@ud  1
  =/  acc=(list @ud)  ~
  |-
  ?:  =(i n)  (flop acc)
  $(i +(i), a b, b (add a b), acc [a acc])
++  is-prime
  |=  n=@ud
  ^-  ?
  ?:  (lth n 2)  %.n
  =/  d=@ud  2
  |-
  ?:  (gth (mul d d) n)  %.y
  ?:  =(0 (mod n d))  %.n
  $(d +(d))
++  is-palin
  |=  t=tape
  ^-  ?
  =(t (flop t))
++  factorial
  |=  n=@ud
  ^-  @ud
  =/  acc=@ud  1
  |-
  ?:  (lte n 1)  acc
  $(n (dec n), acc (mul acc n))
++  bin-to-dec
  |=  bits=tape
  ^-  @ud
  (roll bits |=([c=@t acc=@ud] (add (mul acc 2) ?:(=(c '1') 1 0))))
++  sort-list
  |=  xs=(list @ud)
  ^-  (list @ud)
  (sort xs lth)
++  gcd
  |=  [a=@ud b=@ud]
  ^-  @ud
  ?:  =(b 0)  a
  $(a b, b (mod a b))
++  guess-check
  |=  [secret=@ud guess=@ud]
  ^-  tape
  ?:  (lth guess secret)  "higher"
  ?:  (gth guess secret)  "lower"
  "correct"
++  min-max
  |=  xs=(list @ud)
  ^-  [min=@ud max=@ud]
  =/  s=(list @ud)  (sort xs lth)
  [(snag 0 s) (rear s)]
++  c-to-f
  |=  c=@ud
  ^-  @ud
  (add (div (mul c 9) 5) 32)
++  even-or-odd
  |=  n=@ud
  ^-  tape
  ?:  =(0 (mod n 2))  "even"  "odd"
++  calc
  |=  [a=@ud b=@ud op=@t]
  ^-  @ud
  ?+  op  0
    %'+'  (add a b)
    %'-'  (sub a b)
    %'*'  (mul a b)
    %'/'  ?:(=(b 0) 0 (div a b))
  ==
--
