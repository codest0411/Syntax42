param score := 6 * 7;
param celsius := 100;
param fahrenheit := celsius * 9 / 5 + 32;

set N := { 1 .. 4 };
param values[N] := <1> 9, <2> 2, <3> 7, <4> 4;
param lo := min<i> in N : values[i];
param hi := max<i> in N : values[i];

set CAND := { 2 .. 30 };
set PRIMES := { p in CAND with card({ d in 2 .. p - 1 with d * d <= p and p mod d == 0 }) == 0 };

param is_even := if (score mod 2 == 0) then 1 else 0;
param fact5 := prod<i> in { 1 .. 5 } : i;

var x[N] binary;
var total_val integer;

maximize objective: sum<i> in N : values[i] * x[i];

subto budget: sum<i> in N : x[i] <= 2;
subto tie: total_val == sum<i> in N : values[i] * x[i];

do print "score=", score, " f=", fahrenheit, " lo=", lo, " hi=", hi, " fact5=", fact5, " even=", is_even;
do print PRIMES;
