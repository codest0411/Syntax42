#include <stdio.h>
#include <string.h>

%%{
    machine syntax42;

    action bin_zero { bin_val = bin_val * 2; }
    action bin_one  { bin_val = bin_val * 2 + 1; }
    action acc_a    { lhs = lhs * 10 + (fc - '0'); }
    action acc_b    { rhs = rhs * 10 + (fc - '0'); }
    action set_op   { op = fc; }
    action run_calc {
        if (op == '+') calc_res = lhs + rhs;
        else if (op == '-') calc_res = lhs - rhs;
        else if (op == '*') calc_res = lhs * rhs;
        else if (op == '/' && rhs != 0) calc_res = lhs / rhs;
    }

    bin_lit = '0b' ( '0' @bin_zero | '1' @bin_one )+;
    num_a   = [0-9]+ @acc_a;
    num_b   = [0-9]+ @acc_b;
    oper    = [+\-*/] @set_op;
    calc_ex = num_a ' '* oper ' '* num_b %run_calc;

    main := ( bin_lit | calc_ex ) ( ' '* ( bin_lit | calc_ex ) )*;
}%%

%% write data;

int main(void) {
    const char *input = "0b101010 6 * 7";
    const char *p = input, *pe = input + strlen(input), *eof = pe;
    int cs, bin_val = 0, lhs = 0, rhs = 0, calc_res = 0;
    char op = '+';

    %% write init;
    %% write exec;

    printf("bin=%d calc=%d parity=%s\n", bin_val, calc_res, (calc_res % 2 == 0) ? "even" : "odd");
    return 0;
}
