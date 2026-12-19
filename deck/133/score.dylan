Module: syntax42

define constant $answer :: <integer> = 6 * 7;

define method fib (n :: <integer>) => (seq :: <vector>)
  let seq = make(<stretchy-vector>);
  let a = 0;
  let b = 1;
  for (i from 0 below n)
    add!(seq, a);
    let next = a + b;
    a := b;
    b := next;
  end for;
  as(<vector>, seq)
end method fib;

define method prime? (n :: <integer>) => (ok :: <boolean>)
  if (n < 2) #f
  else
    block (return)
      for (d from 2, while: d * d <= n)
        if (modulo(n, d) = 0) return(#f) end if;
      end for;
      #t
    end block
  end if
end method prime?;

define method palindrome? (s :: <string>) => (ok :: <boolean>)
  s = reverse(s)
end method palindrome?;

define method factorial (n :: <integer>) => (acc :: <integer>)
  let acc = 1;
  for (i from 2 to n) acc := acc * i end for;
  acc
end method factorial;

define method bin-to-dec (bits :: <string>) => (val :: <integer>)
  reduce(method (acc, ch) acc * 2 + if (ch == '1') 1 else 0 end end, 0, bits)
end method bin-to-dec;

define method gcd-val (a :: <integer>, b :: <integer>) => (g :: <integer>)
  while (b ~= 0)
    let t = modulo(a, b);
    a := b;
    b := t;
  end while;
  a
end method gcd-val;

define method guess-check (target :: <integer>, g :: <integer>) => (msg :: <string>)
  case
    g < target => "higher";
    g > target => "lower";
    otherwise  => "correct";
  end case
end method guess-check;

define method min-max (arr :: <sequence>) => (mn :: <integer>, mx :: <integer>)
  values(reduce1(min, arr), reduce1(max, arr))
end method min-max;

define method char-freq (s :: <string>) => (tbl :: <table>)
  let tbl = make(<table>);
  for (ch in s) tbl[ch] := element(tbl, ch, default: 0) + 1 end for;
  tbl
end method char-freq;

define method c-to-f (c :: <float>) => (f :: <float>) c * 9.0 / 5.0 + 32.0 end;
define method f-to-c (f :: <float>) => (c :: <float>) (f - 32.0) * 5.0 / 9.0 end;
define method even-or-odd (n :: <integer>) => (p :: <string>) if (even?(n)) "even" else "odd" end end;

define method calc (op :: <character>, a :: <float>, b :: <float>) => (res :: <float>)
  select (op)
    '+' => a + b;
    '-' => a - b;
    '*' => a * b;
    '/' => if (b ~= 0.0) a / b else 0.0 end;
  end select
end method calc;

begin
  let nums = #[9, 2, 7, 4, 1];
  let (mn, mx) = min-max(nums);
  format-out("42=%d prime=%s pal=%s fact=%d rev=%s bin=%d\n",
             $answer, prime?(29), palindrome?("radar"), factorial(6), reverse("hello"), bin-to-dec("101010"));
  format-out("sort=%s gcd=%d guess=%s min=%d max=%d parity=%s calc=%.1f\n",
             sort(nums), gcd-val(84, 30), guess-check(42, 42), mn, mx, even-or-odd(42), calc('*', 6.0, 7.0));
end;
