module syntax42;
    typedef int int_q_t[$];

    function automatic int fib_n(int n);
        int a = 0, b = 1, nxt;
        for (int i = 0; i < n; i++) begin
            nxt = a + b;
            a = b;
            b = nxt;
        end
        return a;
    endfunction

    function automatic bit is_prime(int n);
        if (n < 2) return 1'b0;
        for (int d = 2; d * d <= n; d++) begin
            if (n % d == 0) return 1'b0;
        end
        return 1'b1;
    endfunction

    function automatic string reverse_str(string s);
        string out = "";
        for (int i = s.len() - 1; i >= 0; i--) out = {out, s.getc(i)};
        return out;
    endfunction

    function automatic bit is_palindrome(string s);
        string clean = s.tolower();
        return clean == reverse_str(clean);
    endfunction

    function automatic longint factorial(int n);
        longint acc = 1;
        for (int i = 2; i <= n; i++) acc *= i;
        return acc;
    endfunction

    function automatic int bin_to_dec(string bits);
        int acc = 0;
        for (int i = 0; i < bits.len(); i++) acc = acc * 2 + (bits.getc(i) == "1");
        return acc;
    endfunction

    function automatic int gcd(int a, int b);
        while (b != 0) begin
            int t = a % b;
            a = b;
            b = t;
        end
        return a;
    endfunction

    function automatic string guess_check(int guess, int secret);
        if (guess < secret) return "higher";
        if (guess > secret) return "lower";
        return "correct";
    endfunction

    function automatic real calc(real a, byte op, real b);
        case (op)
            "+": return a + b;
            "-": return a - b;
            "*": return a * b;
            "/": return (b != 0.0) ? (a / b) : 0.0;
            default: return 0.0;
        endcase
    endfunction

    initial begin
        int score = 6 * 7;
        int_q_t nums = '{5, 1, 9, 3, 7, 2};
        nums.sort();
        $display("score=%0d fib7=%0d prime29=%0b pal=%0b fact6=%0d rev=%s bin=%0d",
                 score, fib_n(7), is_prime(29), is_palindrome("RaceCar"), factorial(6),
                 reverse_str("syntax42"), bin_to_dec("101010"));
        $display("minmax=%0d/%0d gcd=%0d guess=%s tempF=%0.1f parity=%s calc=%0.1f",
                 nums[0], nums[$], gcd(42, 30), guess_check(35, score),
                 100.0 * 9.0 / 5.0 + 32.0, (score % 2 == 0) ? "even" : "odd", calc(84.0, "/", 2.0));
    end
endmodule
