\m4_TLV_version 1d: tl-x.org
\SV
   module syntax42(input logic clk, input logic reset, output logic [7:0] out_score);
\TLV
   |pipe
      @0
         $reset = *reset;
         $score[7:0] = 8'd6 * 8'd7;
         $is_even = ($score[0] == 1'b0);
         $guess[7:0] = 8'd35;
         $guess_cmp[1:0] = ($guess < $score) ? 2'd1 : (($guess > $score) ? 2'd2 : 2'd0);
         $temp_c[7:0] = 8'd100;
         $temp_f[15:0] = (($temp_c * 16'd9) / 16'd5) + 16'd32;
      @1
         $fib_a[15:0] = $reset ? 16'd0 : >>1$fib_b;
         $fib_b[15:0] = $reset ? 16'd1 : (>>1$fib_a + >>1$fib_b);
         $fact_idx[7:0] = $reset ? 8'd1 : (>>1$fact_idx + 8'd1);
         $fact_val[15:0] = $reset ? 16'd1 : (>>1$fact_val * $fact_idx);
         $op[1:0] = 2'd3;
         $lhs[15:0] = 16'd84;
         $rhs[15:0] = 16'd2;
         $calc_res[15:0] =
            ($op == 2'd0) ? ($lhs + $rhs) :
            ($op == 2'd1) ? ($lhs - $rhs) :
            ($op == 2'd2) ? ($lhs * $rhs) :
                            (($rhs != 16'd0) ? ($lhs / $rhs) : 16'd0);
   *out_score = |pipe/0$score;
\SV
   endmodule
