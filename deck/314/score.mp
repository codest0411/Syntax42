prologues := 3;
outputtemplate := "%j-%c.svg";

vardef fib(expr n) =
  save a, b, t; a := 0; b := 1;
  for i = 1 upto n: t := a + b; a := b; b := t; endfor
  a
enddef;

vardef fact(expr n) =
  save r; r := 1;
  for i = 2 upto n: r := r * i; endfor
  r
enddef;

vardef gcd_val(expr a, b) =
  save x, y, t; x := a; y := b;
  forever: exitif y = 0; t := x mod y; x := y; y := t; endfor
  x
enddef;

vardef c_to_f(expr c) = c * 9 / 5 + 32 enddef;

beginfig(1);
  numeric answer, unit;
  answer := 6 * 7;
  unit := 1mm;
  pickup pencircle scaled 1.2pt;

  for k = 1 upto 7:
    numeric h; h := fib(k) * 2 * unit;
    path bar; bar := unitsquare xscaled (6*unit) yscaled h shifted ((k * 9)*unit, 0);
    fill bar withcolor (0.2, 0.5, 0.8);
    draw bar;
  endfor

  draw (0, 0)--(80*unit, 0);
  label.top("Syntax42: " & decimal(answer) & " gcd=" & decimal(gcd_val(84, 30)), (40*unit, 32*unit));
  label.bot("25C=" & decimal(c_to_f(25)) & "F  6!=" & decimal(fact(6)), (40*unit, -2*unit));
endfig;
end;
