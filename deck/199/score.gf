abstract Syntax42 = {
  cat
    Challenge ;
    Num ;
    Word ;
    Op ;
    Parity ;
    GuessOutcome ;

  fun
    Answer42 : Challenge ;
    FibSeq : Num -> Challenge ;
    PrimeCheck : Num -> Challenge ;
    PalindromeCheck : Word -> Challenge ;
    FactorialCalc : Num -> Challenge ;
    ReverseWord : Word -> Challenge ;
    BinaryConvert : Word -> Challenge ;
    SortList : Challenge ;
    GcdPair : Num -> Num -> Challenge ;
    GuessCheck : Num -> Num -> GuessOutcome ;
    ArrayMinMax : Challenge ;
    CharFreq : Word -> Challenge ;
    TempCtoF : Num -> Challenge ;
    ParityOf : Num -> Parity ;
    CalcExpr : Op -> Num -> Num -> Challenge ;

    Add, Sub, Mul, Div : Op ;
    Even, Odd : Parity ;
    Higher, Lower, Correct : GuessOutcome ;
    Six, Seven, FortyTwo : Num ;
    Racecar : Word ;
}

resource Syntax42Ops = {
  param
    ParityParam = PEven | POdd ;
    OrderParam = PLess | PEqual | PGreater ;

  oper
    parityStr : ParityParam -> Str = \p -> case p of {
      PEven => "even" ;
      POdd  => "odd"
    } ;

    guessStr : OrderParam -> Str = \o -> case o of {
      PLess    => "higher" ;
      PGreater => "lower" ;
      PEqual   => "correct"
    } ;
}
