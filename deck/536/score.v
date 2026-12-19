module syntax42;
    localparam integer SCORE = 6 * 7;

    function integer fib;
        input integer n;
        integer i, a, b, t;
        begin
            a = 0; b = 1;
            if (n == 0) fib = 0;
            else begin
                for (i = 2; i <= n; i = i + 1) begin
                    t = a + b; a = b; b = t;
                end
                fib = b;
            end
        end
    endfunction

    function integer is_prime;
        input integer n;
        integer d;
        begin
            is_prime = (n >= 2) ? 1 : 0;
            for (d = 2; d * d <= n; d = d + 1)
                if (n % d == 0) is_prime = 0;
        end
    endfunction

    function integer factorial;
        input integer n;
        integer i, acc;
        begin
            acc = 1;
            for (i = 2; i <= n; i = i + 1) acc = acc * i;
            factorial = acc;
        end
    endfunction

    function integer gcd;
        input integer a, b;
        integer x, y, t;
        begin
            x = (a < 0) ? -a : a;
            y = (b < 0) ? -b : b;
            while (y != 0) begin t = x % y; x = y; y = t; end
            gcd = x;
        end
    endfunction

    function integer bin_to_dec;
        input [7:0] bits;
        begin
            bin_to_dec = bits;
        end
    endfunction

    function integer c_to_f;
        input integer c;
        begin
            c_to_f = (c * 9) / 5 + 32;
        end
    endfunction

    function integer is_even;
        input integer n;
        begin
            is_even = (n % 2 == 0) ? 1 : 0;
        end
    endfunction

    function integer calc;
        input integer a, b;
        input [7:0] op;
        begin
            case (op)
                "+": calc = a + b;
                "-": calc = a - b;
                "*": calc = a * b;
                "/": calc = (b != 0) ? (a / b) : 0;
                default: calc = 0;
            endcase
        end
    endfunction

    initial begin
        $display("score=%0d fib7=%0d prime29=%0d fact5=%0d gcd=%0d bin=%0d c2f=%0d even=%0d calc=%0d",
            SCORE, fib(7), is_prime(29), factorial(5), gcd(42, 30),
            bin_to_dec(8'b00101010), c_to_f(100), is_even(42), calc(6, 7, "*"));
    end
endmodule
