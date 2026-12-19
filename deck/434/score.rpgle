**free
ctl-opt dftactgrp(*no) actgrp(*new);

dcl-s nums int(10) dim(5);
dcl-s freq int(10) dim(256);
dcl-s i int(10);
dcl-s lo int(10);
dcl-s hi int(10);
dcl-s score int(10);
dcl-s txt varchar(16) inz('syntax42');

score = 6 * 7;
nums(1) = 9; nums(2) = 2; nums(3) = 7; nums(4) = 4; nums(5) = 1;
lo = %minarr(nums);
hi = %maxarr(nums);
sorta nums;

for i = 1 to %len(txt);
  freq(48) += (%subst(txt:i:1) = '4' ? 1 : 0);
endfor;

dsply ('score=' + %char(score) + ' fib=' + %char(fib(10)) + ' prime=' + %char(isPrime(29)));
dsply ('pal=' + %char(isPalindrome('radar')) + ' fact=' + %char(factorial(6)) + ' rev=' + revStr('rpgle'));
dsply ('bin=' + %char(binToDec('101010')) + ' sorted0=' + %char(nums(1)) + ' gcd=' + %char(gcd(48:18)));
dsply ('guess=' + guessCheck(40:42) + ' min=' + %char(lo) + ' max=' + %char(hi));
dsply ('c2f=' + %char(cToF(100)) + ' parity=' + evenOrOdd(score) + ' calc=' + %char(calc(21:2:'*')));
*inlr = *on;

dcl-proc fib;
  dcl-pi *n int(10); n int(10) value; end-pi;
  dcl-s a int(10) inz(0); dcl-s b int(10) inz(1); dcl-s k int(10); dcl-s t int(10);
  for k = 1 to n; t = a + b; a = b; b = t; endfor;
  return a;
end-proc;

dcl-proc isPrime;
  dcl-pi *n ind; n int(10) value; end-pi;
  dcl-s d int(10) inz(2);
  if n < 2; return *off; endif;
  dow d * d <= n;
    if %rem(n:d) = 0; return *off; endif;
    d += 1;
  enddo;
  return *on;
end-proc;

dcl-proc revStr;
  dcl-pi *n varchar(64); s varchar(64) value; end-pi;
  dcl-s r varchar(64) inz(''); dcl-s k int(10);
  for k = %len(s) downto 1; r += %subst(s:k:1); endfor;
  return r;
end-proc;

dcl-proc isPalindrome;
  dcl-pi *n ind; s varchar(64) value; end-pi;
  return s = revStr(s);
end-proc;

dcl-proc factorial;
  dcl-pi *n int(20); n int(10) value; end-pi;
  dcl-s r int(20) inz(1); dcl-s k int(10);
  for k = 2 to n; r *= k; endfor;
  return r;
end-proc;

dcl-proc binToDec;
  dcl-pi *n int(10); b varchar(32) value; end-pi;
  dcl-s v int(10) inz(0); dcl-s k int(10);
  for k = 1 to %len(b);
    v = v * 2;
    if %subst(b:k:1) = '1'; v += 1; endif;
  endfor;
  return v;
end-proc;

dcl-proc gcd;
  dcl-pi *n int(10); a int(10) value; b int(10) value; end-pi;
  dcl-s t int(10);
  dow b <> 0; t = %rem(a:b); a = b; b = t; enddo;
  return a;
end-proc;

dcl-proc guessCheck;
  dcl-pi *n varchar(8); g int(10) value; tgt int(10) value; end-pi;
  if g < tgt; return 'higher'; endif;
  if g > tgt; return 'lower'; endif;
  return 'correct';
end-proc;

dcl-proc cToF;
  dcl-pi *n packed(9:2); c packed(9:2) value; end-pi;
  return c * 9 / 5 + 32;
end-proc;

dcl-proc evenOrOdd;
  dcl-pi *n varchar(4); n int(10) value; end-pi;
  if %rem(n:2) = 0; return 'even'; else; return 'odd'; endif;
end-proc;

dcl-proc calc;
  dcl-pi *n packed(11:2); a packed(11:2) value; b packed(11:2) value; op char(1) value; end-pi;
  select;
    when op = '+'; return a + b;
    when op = '-'; return a - b;
    when op = '*'; return a * b;
    when op = '/'; return a / b;
  endsl;
  return 0;
end-proc;
