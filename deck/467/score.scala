object Syntax42 {
  val score: Int = 6 * 7

  def fibonacci(n: Int): List[Int] = {
    LazyList.iterate((0, 1)) { case (a, b) => (b, a + b) }.map(_._1).take(n).toList
  }

  def isPrime(n: Int): Boolean =
    n >= 2 && (2 to math.sqrt(n).toInt).forall(n % _ != 0)

  def isPalindrome(s: String): Boolean = {
    val clean = s.toLowerCase
    clean == clean.reverse
  }

  def factorial(n: Int): Long = (1L to n.toLong).product

  def reverseString(s: String): String = s.reverse

  def binToDec(bits: String): Int =
    bits.foldLeft(0)((acc, c) => acc * 2 + (if (c == '1') 1 else 0))

  def quickSort(xs: List[Int]): List[Int] = xs match {
    case Nil => Nil
    case p :: tail =>
      val (lo, hi) = tail.partition(_ < p)
      quickSort(lo) ::: p :: quickSort(hi)
  }

  @annotation.tailrec
  def gcd(a: Int, b: Int): Int = if (b == 0) a.abs else gcd(b, a % b)

  def guessCheck(guess: Int, secret: Int = score): String =
    if (guess < secret) "higher" else if (guess > secret) "lower" else "correct"

  def minMax(xs: List[Int]): (Int, Int) = (xs.min, xs.max)

  def charFreq(s: String): Map[Char, Int] =
    s.groupBy(identity).view.mapValues(_.length).toMap

  def cToF(c: Double): Double = c * 9.0 / 5.0 + 32.0
  def fToC(f: Double): Double = (f - 32.0) * 5.0 / 9.0
  def evenOrOdd(n: Int): String = if (n % 2 == 0) "even" else "odd"

  def calc(a: Double, op: Char, b: Double): Option[Double] = op match {
    case '+' => Some(a + b)
    case '-' => Some(a - b)
    case '*' => Some(a * b)
    case '/' if b != 0 => Some(a / b)
    case _ => None
  }

  def main(args: Array[String]): Unit = {
    val nums = List(5, 1, 9, 3, 7, 2)
    println(s"score=$score fib=${fibonacci(8)} prime=${isPrime(29)} pal=${isPalindrome("RaceCar")}")
    println(s"fact=${factorial(6)} rev=${reverseString("syntax42")} bin=${binToDec("101010")}")
    println(s"sort=${quickSort(nums)} gcd=${gcd(42, 30)} guess=${guessCheck(35)}")
    println(s"minmax=${minMax(nums)} freq=${charFreq("syntax42")}")
    println(s"temp=(${cToF(100)},${fToC(212)}) parity=${evenOrOdd(42)} calc=${calc(84, '/', 2)}")
  }
}
