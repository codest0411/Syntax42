\version "2.24.0"

\header {
  title = "Syntax42 Etude in LilyPond"
  composer = "Syntax42"
  tagline = ##f
}

#(define (multiply a b) (* a b))

#(define (fib-seq n)
   (let loop ((i 0) (a 0) (b 1) (acc '()))
     (if (>= i n)
         (reverse acc)
         (loop (+ i 1) b (+ a b) (cons a acc)))))

#(define (factorial n)
   (if (<= n 1) 1 (* n (factorial (- n 1)))))

#(define (is-prime? n)
   (and (>= n 2)
        (let loop ((d 2))
          (cond ((> (* d d) n) #t)
                ((= (modulo n d) 0) #f)
                (else (loop (+ d 1)))))))

#(define (gcd-euclid a b)
   (if (= b 0) a (gcd-euclid b (modulo a b))))

#(define answer42 (multiply 6 7))
#(define prime17 (is-prime? 17))
#(define fact6 (factorial 6))

\markup {
  \column {
    \line { #(format #f "6 * 7 = ~a | fib(7) = ~a" answer42 (fib-seq 7)) }
    \line { #(format #f "prime(17) = ~a | fact(6) = ~a | gcd(42,18) = ~a"
                     prime17 fact6 (gcd-euclid 42 18)) }
  }
}

\score {
  \new Staff {
    \clef treble
    \time 4/4
    c'4 d' e' f' | g'4 a' b' c'' |
    \bar "|."
  }
  \layout {}
}
