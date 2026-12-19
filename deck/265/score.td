class Challenge<string name, int expected> {
  string Name = name;
  int Expected = expected;
  bit Implemented = 1;
}

class BinaryOp<string sym> {
  string Symbol = sym;
}

def AddOp : BinaryOp<"+">;
def SubOp : BinaryOp<"-">;
def MulOp : BinaryOp<"*">;
def DivOp : BinaryOp<"/">;

let Name = "Answer42" in {
  def Answer : Challenge<"6 * 7", !mul(6, 7)>;
}

def Fact6 : Challenge<"factorial(6)", !mul(1, 2, 3, 4, 5, 6)>;
def Fib6 : Challenge<"fibonacci(6)", 8>;
def Gcd42_18 : Challenge<"gcd(42, 18)", 6>;
def Bin101010 : Challenge<"binToDec(101010)", !add(!shl(1, 5), !shl(1, 3), !shl(1, 1))>;
def BoilingF : Challenge<"cToF(100)", !add(!div(!mul(100, 9), 5), 32)>;

class ParityRule<int n> {
  int Value = n;
  string Label = !if(!eq(!and(n, 1), 0), "even", "odd");
}

def Parity42 : ParityRule<42>;
def Parity17 : ParityRule<17>;

class SortedSamples {
  list<int> Unsorted = [5, 1, 4, 2, 8];
  list<int> Sorted = [1, 2, 4, 5, 8];
  int Min = 1;
  int Max = 8;
}

def Samples : SortedSamples;

def Syntax42Suite {
  list<Challenge> Items = [Answer, Fact6, Fib6, Gcd42_18, Bin101010, BoilingF];
  list<BinaryOp> Ops = [AddOp, SubOp, MulOp, DivOp];
}
