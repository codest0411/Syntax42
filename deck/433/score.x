const SCORE = 42;

enum calc_op {
    OP_ADD = 1,
    OP_SUB = 2,
    OP_MUL = 3,
    OP_DIV = 4
};

struct int_pair {
    int a;
    int b;
};

struct calc_req {
    double a;
    double b;
    calc_op op;
};

struct minmax_res {
    int min_val;
    int max_val;
};

struct char_count {
    char ch;
    int count;
};

typedef int int_seq<>;
typedef char_count freq_map<>;

program SYNTAX42_PROG {
    version SYNTAX42_V1 {
        int        GET_SCORE(void)        = 1;
        int        FIB(int)               = 2;
        bool       IS_PRIME(int)          = 3;
        bool       IS_PALINDROME(string)  = 4;
        hyper      FACTORIAL(int)         = 5;
        string     REVERSE_STR(string)    = 6;
        int        BIN_TO_DEC(string)     = 7;
        int_seq    SORT_NUMS(int_seq)     = 8;
        int        GCD(int_pair)          = 9;
        string     GUESS_CHECK(int_pair)  = 10;
        minmax_res MIN_MAX(int_seq)       = 11;
        freq_map   CHAR_FREQ(string)      = 12;
        double     C_TO_F(double)         = 13;
        string     EVEN_OR_ODD(int)       = 14;
        double     CALC(calc_req)         = 15;
    } = 1;
} = 0x20000042;
