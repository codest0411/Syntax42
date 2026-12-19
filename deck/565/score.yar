import "math"

rule Syntax42_Answer_And_Parity {
    meta:
        description = "Matches 42-byte payloads whose first byte is even and equals 6 * 7"
    strings:
        $tag = "SYNTAX42" ascii
        $bin42 = "101010" ascii
    condition:
        filesize == 42 and
        uint8(0) == 6 * 7 and
        uint8(0) % 2 == 0 and
        ($tag or $bin42)
}

rule Syntax42_Prime_And_Factorial {
    meta:
        description = "Validates prime byte marker 29 and factorial 5! = 120"
    condition:
        filesize >= 4 and
        uint8(0) == 29 and
        for all d in (2..5) : (uint8(0) % d != 0) and
        uint8(1) == 1 * 2 * 3 * 4 * 5
}

rule Syntax42_Palindrome_And_Calculator {
    meta:
        description = "Detects palindromic header bytes and calculator operator tokens"
    strings:
        $ops = /[0-9]+[+\-\*\/][0-9]+/ ascii
    condition:
        filesize >= 5 and
        uint8(0) == uint8(4) and
        uint8(1) == uint8(3) and
        $ops and
        math.min(uint8(0), uint8(1)) < math.max(uint8(0), uint8(1))
}
