package require PWI_Glyph 2.18

pw::Application reset

proc answer42 {} { return [expr {6 * 7}] }

proc fib {n} {
    set seq {}
    set a 0; set b 1
    for {set i 0} {$i < $n} {incr i} {
        lappend seq $a
        set nxt [expr {$a + $b}]
        set a $b; set b $nxt
    }
    return $seq
}

proc isPrime {n} {
    if {$n < 2} { return 0 }
    for {set d 2} {$d * $d <= $n} {incr d} {
        if {$n % $d == 0} { return 0 }
    }
    return 1
}

proc isPalindrome {s} { return [expr {$s eq [string reverse $s]}] }

proc factorial {n} {
    set acc 1
    for {set i 2} {$i <= $n} {incr i} { set acc [expr {$acc * $i}] }
    return $acc
}

proc binToDec {bits} {
    set acc 0
    foreach ch [split $bits ""] { set acc [expr {$acc * 2 + ($ch eq "1")}] }
    return $acc
}

proc gcd {a b} {
    while {$b != 0} { set t [expr {$a % $b}]; set a $b; set b $t }
    return $a
}

proc cToF {c} { return [expr {$c * 9.0 / 5.0 + 32.0}] }
proc evenOrOdd {n} { return [expr {$n % 2 == 0 ? "even" : "odd"}] }

set ans [answer42]
set dom [pw::DomainStructured create]
$dom addPoint [list 0.0 0.0 0.0]
$dom addPoint [list $ans 0.0 0.0]
$dom addPoint [list $ans [cToF 20.0] 0.0]
$dom addPoint [list 0.0 [cToF 20.0] 0.0]
$dom close
$dom setDimension 1 [gcd 84 30]
$dom setDimension 2 [llength [fib 8]]
$dom generate
puts "Syntax42=$ans prime29=[isPrime 29] bin=[binToDec 101010] parity=[evenOrOdd $ans]"
