$! Syntax42 challenges in OpenVMS DCL
$ answer = 6 * 7
$ WRITE SYS$OUTPUT "42 = ", answer
$!
$! Factorial of 6
$ fact = 1
$ i = 2
$FACT_LOOP:
$ IF i .GT. 6 THEN GOTO FACT_DONE
$ fact = fact * i
$ i = i + 1
$ GOTO FACT_LOOP
$FACT_DONE:
$ WRITE SYS$OUTPUT "fact(6) = ", fact
$!
$! Fibonacci F(10)
$ a = 0
$ b = 1
$ k = 0
$FIB_LOOP:
$ IF k .GE. 10 THEN GOTO FIB_DONE
$ t = a + b
$ a = b
$ b = t
$ k = k + 1
$ GOTO FIB_LOOP
$FIB_DONE:
$ WRITE SYS$OUTPUT "fib(10) = ", a
$!
$! Reverse string & Palindrome check
$ word = "radar"
$ rev = ""
$ idx = F$LENGTH(word) - 1
$REV_LOOP:
$ IF idx .LT. 0 THEN GOTO REV_DONE
$ rev = rev + F$EXTRACT(idx, 1, word)
$ idx = idx - 1
$ GOTO REV_LOOP
$REV_DONE:
$ WRITE SYS$OUTPUT "rev=", rev, " palindrome=", (word .EQS. rev)
$!
$! GCD(84, 30), Guess check, Temp C->F, Parity
$ ga = 84
$ gb = 30
$GCD_LOOP:
$ IF gb .EQ. 0 THEN GOTO GCD_DONE
$ rem = ga - (ga / gb) * gb
$ ga = gb
$ gb = rem
$ GOTO GCD_LOOP
$GCD_DONE:
$ temp_f = 100 * 9 / 5 + 32
$ parity = "odd"
$ IF (answer - (answer / 2) * 2) .EQ. 0 THEN parity = "even"
$ WRITE SYS$OUTPUT "gcd=", ga, " tempF=", temp_f, " parity=", parity
$ EXIT
