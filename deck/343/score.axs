PROGRAM_NAME='Syntax42'

DEFINE_DEVICE
dvTP      = 10001:1:0
dvDisplay = 5001:1:0

DEFINE_CONSTANT
INTEGER SCORE_ANSWER = 42
INTEGER SECRET_NUM   = 42

DEFINE_VARIABLE
INTEGER nCurrentGuess = 40
INTEGER nSorted[5]    = {9, 3, 7, 1, 5}
DOUBLE  dTempF

DEFINE_FUNCTION INTEGER Answer() { RETURN 6 * 7; }

DEFINE_FUNCTION INTEGER CalcFib(INTEGER n)
{
    STACK_VAR INTEGER a, b, t, i
    a = 0; b = 1;
    FOR (i = 1; i <= n; i++) { t = a + b; a = b; b = t; }
    RETURN a;
}

DEFINE_FUNCTION CHAR IsPrime(INTEGER n)
{
    STACK_VAR INTEGER d
    IF (n < 2) RETURN 0;
    FOR (d = 2; d * d <= n; d++) { IF ((n % d) == 0) RETURN 0; }
    RETURN 1;
}

DEFINE_FUNCTION LONG CalcFactorial(INTEGER n)
{
    STACK_VAR INTEGER i
    STACK_VAR LONG r
    r = 1;
    FOR (i = 2; i <= n; i++) r = r * i;
    RETURN r;
}

DEFINE_FUNCTION INTEGER CalcGcd(INTEGER a, INTEGER b)
{
    STACK_VAR INTEGER t
    WHILE (b != 0) { t = a % b; a = b; b = t; }
    RETURN a;
}

DEFINE_FUNCTION DOUBLE CtoF(DOUBLE c) { RETURN (c * 9.0 / 5.0) + 32.0; }
DEFINE_FUNCTION CHAR IsEven(INTEGER n) { RETURN (n % 2) == 0; }

DEFINE_START
dTempF = CtoF(25.0)

DEFINE_EVENT
BUTTON_EVENT[dvTP, 1]
{
    PUSH:
    {
        IF (nCurrentGuess < SECRET_NUM)
            SEND_STRING dvDisplay, "'higher'"
        ELSE IF (nCurrentGuess > SECRET_NUM)
            SEND_STRING dvDisplay, "'lower'"
        ELSE
            SEND_STRING dvDisplay, "'correct'"

        SEND_COMMAND dvTP, "'^TXT-1,0,42=', ITOA(Answer()), ' Fib10=', ITOA(CalcFib(10)), ' GCD=', ITOA(CalcGcd(84, 30))"
    }
}
