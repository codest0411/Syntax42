#include "Types.r"

#define SCORE (6 * 7)
#define FIB_10 55
#define FACT_6 720
#define GCD_48_18 6

type 'S42C' {
    integer;    /* target score (42) */
    integer;    /* fib(10)           */
    integer;    /* fact(6)           */
    integer;    /* gcd(48, 18)       */
    integer;    /* temp 100C in F    */
    byte;       /* is 42 even (1/0)  */
    pstring;    /* summary label     */
};

resource 'S42C' (128, "Syntax42") {
    SCORE,
    FIB_10,
    FACT_6,
    GCD_48_18,
    (100 * 9) / 5 + 32,
    (SCORE % 2 == 0) ? 1 : 0,
    "score=42 binary=101010"
};

resource 'STR#' (128, "Hints") {
    {
        "higher",
        "lower",
        "correct",
        "even",
        "odd"
    }
};
