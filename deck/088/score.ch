data nat -> C = zero : 1 -> C
               | succ : C -> C.

data list(A) -> C = nil  : 1 -> C
                   | cons : A * C -> C.

data bool -> C = ff : 1 -> C
               | tt : 1 -> C.

def add : nat * nat -> nat
  = (x, y) => {| zero: () => y | succ: s => succ s |} x.

def mult : nat * nat -> nat
  = (x, y) => {| zero: () => zero | succ: s => add(y, s) |} x.

def answer : 1 -> nat
  = () => mult(succ succ succ succ succ succ zero,
               succ succ succ succ succ succ succ zero).

def pred : nat -> nat
  = x => {| zero: () => zero | succ: n => n |} x.

def fact : nat -> nat
  = x => p1 {| zero: () => (succ zero, zero)
             | succ: (f, n) => (mult(succ n, f), succ n) |} x.

def fib : nat -> nat
  = x => p0 {| zero: () => (zero, succ zero)
             | succ: (a, b) => (b, add(a, b)) |} x.

def is_even : nat -> bool
  = x => {| zero: () => tt
          | succ: b => {| ff: () => tt | tt: () => ff |} b |} x.

def append : list(A) * list(A) -> list(A)
  = (xs, ys) => {| nil: () => ys | cons: (h, t) => cons(h, t) |} xs.

def reverse : list(A) -> list(A)
  = xs => {| nil: () => nil | cons: (h, t) => append(t, cons(h, nil)) |} xs.

def length : list(A) -> nat
  = xs => {| nil: () => zero | cons: (_, n) => succ n |} xs.

def c_to_f_step : nat -> nat
  = c => add(mult(c, succ succ zero), succ succ succ succ succ succ succ succ succ succ
             succ succ succ succ succ succ succ succ succ succ
             succ succ succ succ succ succ succ succ succ succ succ succ zero).
