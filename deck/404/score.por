programa {
  inclua biblioteca Texto --> t

  funcao inteiro fib(inteiro n) {
    inteiro a = 0, b = 1, tmp
    para (inteiro i = 0; i < n; i++) { tmp = a + b; a = b; b = tmp }
    retorne a
  }

  funcao logico ehPrimo(inteiro n) {
    se (n < 2) retorne falso
    para (inteiro d = 2; d * d <= n; d++) {
      se (n % d == 0) retorne falso
    }
    retorne verdadeiro
  }

  funcao cadeia inverter(cadeia s) {
    cadeia r = ""
    para (inteiro i = t.numero_caracteres(s) - 1; i >= 0; i--) {
      r = r + t.obter_caracter(s, i)
    }
    retorne r
  }

  funcao logico ehPalindromo(cadeia s) { retorne s == inverter(s) }

  funcao inteiro fatorial(inteiro n) {
    inteiro r = 1
    para (inteiro i = 2; i <= n; i++) r = r * i
    retorne r
  }

  funcao inteiro binParaDec(cadeia b) {
    inteiro v = 0
    para (inteiro i = 0; i < t.numero_caracteres(b); i++) {
      v = v * 2
      se (t.obter_caracter(b, i) == '1') v = v + 1
    }
    retorne v
  }

  funcao inteiro mdc(inteiro a, inteiro b) {
    enquanto (b != 0) { inteiro tmp = a % b; a = b; b = tmp }
    retorne a
  }

  funcao cadeia palpite(inteiro g, inteiro alvo) {
    se (g < alvo) retorne "higher"
    se (g > alvo) retorne "lower"
    retorne "correct"
  }

  funcao real cParaF(real c) { retorne c * 9.0 / 5.0 + 32.0 }
  funcao cadeia parOuImpar(inteiro n) { se (n % 2 == 0) retorne "even" senao retorne "odd" }

  funcao real calc(real a, real b, caracter op) {
    escolha (op) {
      caso '+': retorne a + b
      caso '-': retorne a - b
      caso '*': retorne a * b
      caso '/': retorne a / b
    }
    retorne 0.0
  }

  funcao inicio() {
    inteiro nums[5] = {9, 2, 7, 4, 1}, freq[256]
    para (inteiro i = 0; i < 4; i++)
      para (inteiro j = i + 1; j < 5; j++)
        se (nums[j] < nums[i]) { inteiro tmp = nums[i]; nums[i] = nums[j]; nums[j] = tmp }
    cadeia txt = "syntax42"
    para (inteiro i = 0; i < t.numero_caracteres(txt); i++) {
      se (t.obter_caracter(txt, i) == '4') freq[52]++
    }
    escreva("score=", 6 * 7, " fib=", fib(10), " primo=", ehPrimo(29), " pal=", ehPalindromo("radar"), "\n")
    escreva("fat=", fatorial(6), " rev=", inverter("portugol"), " bin=", binParaDec("101010"), "\n")
    escreva("min=", nums[0], " max=", nums[4], " mdc=", mdc(48, 18), " palpite=", palpite(40, 42), "\n")
    escreva("c2f=", cParaF(100.0), " paridade=", parOuImpar(42), " calc=", calc(21.0, 2.0, '*'), "\n")
  }
}
