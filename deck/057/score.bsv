package Syntax42;

typedef enum { OpAdd, OpSub, OpMul, OpDiv } CalcOp deriving (Bits, Eq);
typedef enum { HintHigher, HintLower, HintCorrect } GuessHint deriving (Bits, Eq);

interface Syntax42_IFC;
    method Int#(32) answer42();
    method Action startFib(UInt#(8) n);
    method Int#(32) fibResult();
    method Action startGcd(UInt#(32) a, UInt#(32) b);
    method UInt#(32) gcdResult();
    method Bool isEven(Int#(32) n);
    method GuessHint guessCheck(Int#(32) guess, Int#(32) target);
    method Int#(32) cToF(Int#(32) celsius);
    method Int#(32) calc(Int#(32) a, Int#(32) b, CalcOp op);
    method UInt#(32) binToDec(Bit#(8) bits);
endinterface

(* synthesize *)
module mkSyntax42(Syntax42_IFC);
    Reg#(UInt#(8))  fibCount <- mkReg(0);
    Reg#(Int#(32))  fibA     <- mkReg(0);
    Reg#(Int#(32))  fibB     <- mkReg(1);

    Reg#(UInt#(32)) gcdA     <- mkReg(0);
    Reg#(UInt#(32)) gcdB     <- mkReg(0);

    rule stepFib (fibCount > 0);
        fibA     <= fibB;
        fibB     <= fibA + fibB;
        fibCount <= fibCount - 1;
    endrule

    rule stepGcd (gcdB != 0);
        gcdA <= gcdB;
        gcdB <= gcdA % gcdB;
    endrule

    method Int#(32) answer42() = 6 * 7;

    method Action startFib(UInt#(8) n) if (fibCount == 0);
        fibA <= 0;
        fibB <= 1;
        fibCount <= n;
    endmethod

    method Int#(32) fibResult() if (fibCount == 0) = fibA;

    method Action startGcd(UInt#(32) a, UInt#(32) b) if (gcdB == 0);
        gcdA <= a;
        gcdB <= b;
    endmethod

    method UInt#(32) gcdResult() if (gcdB == 0) = gcdA;

    method Bool isEven(Int#(32) n) = (n[0] == 0);

    method GuessHint guessCheck(Int#(32) guess, Int#(32) target);
        if (guess < target) return HintHigher;
        else if (guess > target) return HintLower;
        else return HintCorrect;
    endmethod

    method Int#(32) cToF(Int#(32) celsius) = ((celsius * 9) / 5) + 32;

    method Int#(32) calc(Int#(32) a, Int#(32) b, CalcOp op);
        case (op)
            OpAdd: return a + b;
            OpSub: return a - b;
            OpMul: return a * b;
            OpDiv: return (b != 0) ? (a / b) : 0;
        endcase
    endmethod

    method UInt#(32) binToDec(Bit#(8) bits) = unpack(zeroExtend(bits));
endmodule

endpackage: Syntax42
