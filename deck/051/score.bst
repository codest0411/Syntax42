ENTRY
  { author title year }
  {}
  { label }

INTEGERS { a b acc i n rem tmp }
STRINGS { s out }

FUNCTION {mul}
{ 'b :=
  'a :=
  #0 'acc :=
  { b #0 > }
    { acc a + 'acc :=
      b #1 - 'b :=
    }
  while$
  acc
}

FUNCTION {mod}
{ 'b :=
  'a :=
  { a b < not }
    { a b - 'a := }
  while$
  a
}

FUNCTION {answer42}
{ #6 #7 mul }

FUNCTION {factorial}
{ 'n :=
  #1 'acc :=
  #2 'i :=
  { i n > not }
    { acc i mul 'acc :=
      i #1 + 'i :=
    }
  while$
  acc
}

FUNCTION {fibonacci}
{ 'n :=
  #0 'a :=
  #1 'b :=
  #0 'i :=
  { i n < }
    { a b + 'tmp :=
      b 'a :=
      tmp 'b :=
      i #1 + 'i :=
    }
  while$
  a
}

FUNCTION {gcd}
{ 'b :=
  'a :=
  { b #0 > }
    { a b mod 'rem :=
      b 'a :=
      rem 'b :=
    }
  while$
  a
}

FUNCTION {is.even}
{ #2 mod #0 =
    { "even" }
    { "odd" }
  if$
}

FUNCTION {reverse.str}
{ 's :=
  "" 'out :=
  s text.length$ 'i :=
  { i #0 > }
    { out s i #1 substring$ * 'out :=
      i #1 - 'i :=
    }
  while$
  out
}

FUNCTION {format.syntax42}
{ "42=" answer42 int.to.str$ *
  ", Fib(8)=" * #8 fibonacci int.to.str$ *
  ", Fact(6)=" * #6 factorial int.to.str$ *
  ", GCD(42,30)=" * #42 #30 gcd int.to.str$ *
  ", Parity=" * #42 is.even *
  ", Rev=" * "syntax" reverse.str *
  write$ newline$
}

READ
ITERATE {format.syntax42}
