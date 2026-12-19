:local score (6 * 7)
:put ("score=" . $score)

:local fib do={
    :local n [:tonum $1]
    :local a 0
    :local b 1
    :local out ""
    :for i from=1 to=$n do={
        :set out ($out . $a . " ")
        :local next ($a + $b)
        :set a $b
        :set b $next
    }
    :return $out
}

:local isPrime do={
    :local n [:tonum $1]
    :if ($n < 2) do={ :return false }
    :local d 2
    :while (($d * $d) <= $n) do={
        :if (($n % $d) = 0) do={ :return false }
        :set d ($d + 1)
    }
    :return true
}

:local reverseStr do={
    :local s [:tostr $1]
    :local out ""
    :local i ([:len $s] - 1)
    :while ($i >= 0) do={
        :set out ($out . [:pick $s $i ($i + 1)])
        :set i ($i - 1)
    }
    :return $out
}

:local factorial do={
    :local n [:tonum $1]
    :local acc 1
    :for i from=2 to=$n do={ :set acc ($acc * $i) }
    :return $acc
}

:local binToDec do={
    :local bits [:tostr $1]
    :local acc 0
    :for i from=0 to=([:len $bits] - 1) do={
        :local c [:pick $bits $i ($i + 1)]
        :set acc ($acc * 2)
        :if ($c = "1") do={ :set acc ($acc + 1) }
    }
    :return $acc
}

:local gcd do={
    :local a [:tonum $1]
    :local b [:tonum $2]
    :while ($b != 0) do={
        :local t ($a % $b)
        :set a $b
        :set b $t
    }
    :return $a
}

:local guessCheck do={
    :local g [:tonum $1]
    :local s [:tonum $2]
    :if ($g < $s) do={ :return "higher" }
    :if ($g > $s) do={ :return "lower" }
    :return "correct"
}

:local minMax do={
    :local arr $1
    :local lo ($arr->0)
    :local hi ($arr->0)
    :foreach x in=$arr do={
        :if ($x < $lo) do={ :set lo $x }
        :if ($x > $hi) do={ :set hi $x }
    }
    :return ($lo . "," . $hi)
}

:local evenOdd do={
    :if (([:tonum $1] % 2) = 0) do={ :return "even" }
    :return "odd"
}

:local calc do={
    :local a [:tonum $1]
    :local op $2
    :local b [:tonum $3]
    :if ($op = "+") do={ :return ($a + $b) }
    :if ($op = "-") do={ :return ($a - $b) }
    :if ($op = "*") do={ :return ($a * $b) }
    :if ($op = "/" && $b != 0) do={ :return ($a / $b) }
    :return "err"
}

:put ("fib=" . [$fib 8] . "prime=" . [$isPrime 29] . " rev=" . [$reverseStr "syntax42"])
:put ("fact=" . [$factorial 6] . " bin=" . [$binToDec "101010"] . " gcd=" . [$gcd 42 30])
:put ("guess=" . [$guessCheck 35 42] . " minmax=" . [$minMax {5;1;9;3;7}] . " parity=" . [$evenOdd 42] . " calc=" . [$calc 84 "/" 2])
