version 1.0

workflow Syntax42 {
    input {
        Int number = 42
        Int secret = 42
        Int guess = 30
        Float celsius = 100.0
        Int a = 6
        Int b = 7
        String op = "*"
        String bits = "101010"
        Array[Int] nums = [9, 2, 7, 4]
    }

    Int score = 6 * 7
    String parity = if (number % 2 == 0) then "even" else "odd"
    String hint = if (guess < secret) then "higher" else if (guess > secret) then "lower" else "correct"
    Float fahrenheit = celsius * 9.0 / 5.0 + 32.0
    Int calc_result = if (op == "+") then a + b else if (op == "-") then a - b else if (op == "*") then a * b else if (op == "/" && b != 0) then a / b else 0

    call AnalyzeNumbers {
        input:
            nums = nums,
            bits = bits,
            n = 7
    }

    output {
        Int out_score = score
        String out_parity = parity
        String out_hint = hint
        Float out_f = fahrenheit
        Int out_calc = calc_result
        Int out_fib = AnalyzeNumbers.fib_n
        Int out_dec = AnalyzeNumbers.dec_val
        String out_sorted = AnalyzeNumbers.sorted_csv
    }
}

task AnalyzeNumbers {
    input {
        Array[Int] nums
        String bits
        Int n
    }

    command <<<
        awk 'BEGIN {
            n = ~{n}; a = 0; b = 1;
            for (i = 0; i < n; i++) { t = a + b; a = b; b = t; }
            print a > "fib.txt";
        }'
        echo $((2#~{bits})) > dec.txt
        printf "%s\n" ~{sep=" " nums} | tr ' ' '\n' | sort -n | paste -sd, - > sorted.txt
    >>>

    output {
        Int fib_n = read_int("fib.txt")
        Int dec_val = read_int("dec.txt")
        String sorted_csv = read_string("sorted.txt")
    }

    runtime {
        docker: "ubuntu:24.04"
    }
}
