package Syntax42
  function answer
    output Integer y;
  algorithm
    y := 6 * 7;
  end answer;

  function fibonacci
    input Integer n;
    output Integer y;
  protected
    Integer a := 0;
    Integer b := 1;
    Integer t;
  algorithm
    for i in 1:n loop
      t := a + b;
      a := b;
      b := t;
    end for;
    y := a;
  end fibonacci;

  function isPrime
    input Integer n;
    output Boolean ok;
  protected
    Integer d := 2;
  algorithm
    ok := n >= 2;
    while ok and d * d <= n loop
      if mod(n, d) == 0 then ok := false; end if;
      d := d + 1;
    end while;
  end isPrime;

  function factorial
    input Integer n;
    output Integer res := 1;
  algorithm
    for i in 2:n loop res := res * i; end for;
  end factorial;

  function gcd
    input Integer a0;
    input Integer b0;
    output Integer a := abs(a0);
  protected
    Integer b := abs(b0);
    Integer t;
  algorithm
    while b <> 0 loop t := mod(a, b); a := b; b := t; end while;
  end gcd;

  function cToF
    input Real c;
    output Real f;
  algorithm
    f := c * 9.0 / 5.0 + 32.0;
  end cToF;

  function fToC
    input Real f;
    output Real c;
  algorithm
    c := (f - 32.0) * 5.0 / 9.0;
  end fToC;

  model ThermalScore
    parameter Real targetC = 42.0;
    parameter Real rate = 0.5;
    Real tempC(start = 20.0);
    Real tempF;
    Integer score = answer();
  equation
    der(tempC) = rate * (targetC - tempC);
    tempF = cToF(tempC);
  end ThermalScore;
end Syntax42;
