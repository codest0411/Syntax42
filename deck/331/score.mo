import Nat "mo:base/Nat";
import Int "mo:base/Int";
import Float "mo:base/Float";
import Text "mo:base/Text";
import Char "mo:base/Char";
import Array "mo:base/Array";
import HashMap "mo:base/HashMap";
import Iter "mo:base/Iter";

actor Syntax42 {
  public query func answer() : async Nat { 6 * 7 };

  public query func fib(n : Nat) : async Nat {
    var a = 0; var b = 1; var i = 0;
    while (i < n) { let t = a + b; a := b; b := t; i += 1; };
    a
  };

  public query func isPrime(n : Nat) : async Bool {
    if (n < 2) { return false; };
    var d = 2;
    while (d * d <= n) { if (n % d == 0) { return false; }; d += 1; };
    true
  };

  public query func reverseText(s : Text) : async Text {
    var out = "";
    for (ch in s.chars()) { out := Text.fromChar(ch) # out; };
    out
  };

  public query func isPalindrome(s : Text) : async Bool {
    let rev = await reverseText(s);
    s == rev
  };

  public query func factorial(n : Nat) : async Nat {
    var r = 1; var i = 2;
    while (i <= n) { r *= i; i += 1; };
    r
  };

  public query func binToDec(bits : Text) : async Nat {
    var acc = 0;
    for (ch in bits.chars()) { acc := acc * 2 + (if (ch == '1') 1 else 0); };
    acc
  };

  public query func sortArray(xs : [Int]) : async [Int] { Array.sort(xs, Int.compare) };

  public query func gcd(a0 : Nat, b0 : Nat) : async Nat {
    var a = a0; var b = b0;
    while (b != 0) { let t = a % b; a := b; b := t; };
    a
  };

  public query func guessCheck(secret : Int, guess : Int) : async Text {
    if (guess < secret) "higher" else if (guess > secret) "lower" else "correct"
  };

  public query func minMax(xs : [Int]) : async (Int, Int) {
    var mn = xs[0]; var mx = xs[0];
    for (x in xs.vals()) { if (x < mn) mn := x; if (x > mx) mx := x; };
    (mn, mx)
  };

  public query func charFreq(s : Text) : async [(Char, Nat)] {
    let m = HashMap.HashMap<Char, Nat>(8, Char.equal, func(c) { Char.toNat32(c) });
    for (ch in s.chars()) {
      let cur = switch (m.get(ch)) { case (?v) v; case null 0; };
      m.put(ch, cur + 1);
    };
    Iter.toArray(m.entries())
  };

  public query func cToF(c : Float) : async Float { c * 9.0 / 5.0 + 32.0 };
  public query func fToC(f : Float) : async Float { (f - 32.0) * 5.0 / 9.0 };
  public query func isEven(n : Int) : async Bool { n % 2 == 0 };

  public query func calc(a : Float, b : Float, op : Text) : async ?Float {
    switch (op) {
      case ("+") ?(a + b);
      case ("-") ?(a - b);
      case ("*") ?(a * b);
      case ("/") if (b != 0.0) ?(a / b) else null;
      case _ null;
    }
  };
};
