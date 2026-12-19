set score [expr {6 * 7}]

proc fibonacci {n} {
    set seq {}
    set a 0
    set b 1
    for {set i 0} {$i < $n} {incr i} {
        lappend seq $a
        set nxt [expr {$a + $b}]
        set a $b
        set b $nxt
    }
    return $seq
}

proc is_prime {n} {
    if {$n < 2} {return 0}
    for {set d 2} {$d * $d <= $n} {incr d} {
        if {$n % $d == 0} {return 0}
    }
    return 1
}

proc reverse_str {s} { return [string reverse $s] }

proc is_palindrome {s} {
    set clean [string tolower $s]
    return [expr {$clean eq [string reverse $clean]}]
}

proc factorial {n} {
    set acc 1
    for {set i 2} {$i <= $n} {incr i} {set acc [expr {$acc * $i}]}
    return $acc
}

proc bin_to_dec {bits} {
    set acc 0
    foreach ch [split $bits ""] {
        set acc [expr {$acc * 2 + ($ch eq "1" ? 1 : 0)}]
    }
    return $acc
}

proc sort_nums {xs} { return [lsort -integer $xs] }

proc gcd {a b} {
    while {$b != 0} {
        set t [expr {$a % $b}]
        set a $b
        set b $t
    }
    return $a
}

proc guess_check {guess secret} {
    if {$guess < $secret} {return "higher"}
    if {$guess > $secret} {return "lower"}
    return "correct"
}

proc min_max {xs} {
    set sorted [lsort -integer $xs]
    return [list [lindex $sorted 0] [lindex $sorted end]]
}

proc char_freq {s} {
    set freq [dict create]
    foreach ch [split $s ""] { dict incr freq $ch }
    return $freq
}

proc c_to_f {c} { return [expr {$c * 9.0 / 5.0 + 32.0}] }
proc f_to_c {f} { return [expr {($f - 32.0) * 5.0 / 9.0}] }
proc even_or_odd {n} { return [expr {$n % 2 == 0 ? "even" : "odd"}] }

proc calc {a op b} {
    switch -exact -- $op {
        "+" {return [expr {$a + $b}]}
        "-" {return [expr {$a - $b}]}
        "*" {return [expr {$a * $b}]}
        "/" {if {$b == 0} {return "err"}; return [expr {double($a) / $b}]}
        default {return "err"}
    }
}

set nums {5 1 9 3 7 2}
puts "score=$score fib={[fibonacci 8]} prime=[is_prime 29] pal=[is_palindrome RaceCar]"
puts "fact=[factorial 6] rev=[reverse_str syntax42] bin=[bin_to_dec 101010] sort={[sort_nums $nums]}"
puts "gcd=[gcd 42 30] guess=[guess_check 35 $score] minmax={[min_max $nums]} freq={[char_freq syntax42]}"
puts "temp=[c_to_f 100]/[f_to_c 212] parity=[even_or_odd 42] calc=[calc 84 / 2]"
