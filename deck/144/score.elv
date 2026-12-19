use math
use str

fn answer { * 6 7 }

fn fib {|n|
  var a b = 0 1
  var seq = []
  for _ [(range $n)] {
    set seq = (conj $seq $a)
    set a b = $b (+ $a $b)
  }
  put $seq
}

fn is-prime {|n|
  if (< $n 2) { put $false; return }
  var d = 2
  while (<= (* $d $d) $n) {
    if (== (% $n $d) 0) { put $false; return }
    set d = (+ $d 1)
  }
  put $true
}

fn reverse-str {|s|
  var out = ""
  var i = (- (count $s) 1)
  while (>= $i 0) {
    set out = $out$s[$i]
    set i = (- $i 1)
  }
  put $out
}

fn is-palindrome {|s| ==s $s (reverse-str $s) }

fn factorial {|n|
  var acc = 1
  for i [(range 2 (+ $n 1))] { set acc = (* $acc $i) }
  put $acc
}

fn bin-to-dec {|bits|
  var val = 0
  for ch $bits { set val = (+ (* $val 2) (if (==s $ch "1") { put 1 } else { put 0 })) }
  put $val
}

fn sort-nums {|xs| put [(order $xs)] }

fn gcd {|a b|
  while (!= $b 0) { set a b = $b (% $a $b) }
  put $a
}

fn guess-check {|target g|
  if (< $g $target) { put higher } elif (> $g $target) { put lower } else { put correct }
}

fn min-max {|xs| put [(math:min (all $xs)) (math:max (all $xs))] }

fn char-freq {|s|
  var freq = [&]
  for ch $s { set freq[$ch] = (+ (if (has-key $freq $ch) { put $freq[$ch] } else { put 0 }) 1) }
  put $freq
}

fn c-to-f {|c| + (* $c (/ 9 5)) 32 }
fn f-to-c {|f| * (- $f 32) (/ 5 9) }
fn even-or-odd {|n| if (== (% $n 2) 0) { put even } else { put odd } }

fn calc {|op a b|
  if (==s $op "+") { + $a $b } elif (==s $op "-") { - $a $b } elif (==s $op "*") { * $a $b } elif (==s $op "/") { / $a $b }
}

var nums = [9 2 7 4 1]
echo (answer) (fib 8) (is-prime 29) (is-palindrome radar) (factorial 6) (reverse-str hello)
echo (bin-to-dec 101010) (sort-nums $nums) (gcd 84 30) (guess-check 42 42) (min-max $nums) (c-to-f 100) (even-or-odd 42) (calc "*" 6 7)
