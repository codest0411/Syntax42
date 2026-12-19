(define_constants
  [(SYNTAX42_ANSWER 42)
   (PARITY_MASK 1)])

(define_attr "type" "arith,mul,div,minmax,branch"
  (const_string "arith"))

(define_insn "addsi3"
  [(set (match_operand:SI 0 "register_operand" "=r")
        (plus:SI (match_operand:SI 1 "register_operand" "%r")
                 (match_operand:SI 2 "general_operand" "ri")))]
  ""
  "add\t%0, %1, %2"
  [(set_attr "type" "arith")])

(define_insn "subsi3"
  [(set (match_operand:SI 0 "register_operand" "=r")
        (minus:SI (match_operand:SI 1 "register_operand" "r")
                  (match_operand:SI 2 "general_operand" "ri")))]
  ""
  "sub\t%0, %1, %2"
  [(set_attr "type" "arith")])

(define_insn "mulsi3"
  [(set (match_operand:SI 0 "register_operand" "=r")
        (mult:SI (match_operand:SI 1 "register_operand" "%r")
                 (match_operand:SI 2 "register_operand" "r")))]
  ""
  "mul\t%0, %1, %2"
  [(set_attr "type" "mul")])

(define_insn "divsi3"
  [(set (match_operand:SI 0 "register_operand" "=r")
        (div:SI (match_operand:SI 1 "register_operand" "r")
                (match_operand:SI 2 "register_operand" "r")))]
  ""
  "sdiv\t%0, %1, %2"
  [(set_attr "type" "div")])

(define_insn "sminsi3"
  [(set (match_operand:SI 0 "register_operand" "=r")
        (smin:SI (match_operand:SI 1 "register_operand" "%r")
                 (match_operand:SI 2 "register_operand" "r")))]
  ""
  "min\t%0, %1, %2"
  [(set_attr "type" "minmax")])

(define_insn "smaxsi3"
  [(set (match_operand:SI 0 "register_operand" "=r")
        (smax:SI (match_operand:SI 1 "register_operand" "%r")
                 (match_operand:SI 2 "register_operand" "r")))]
  ""
  "max\t%0, %1, %2"
  [(set_attr "type" "minmax")])

(define_insn "andsi3_parity"
  [(set (match_operand:SI 0 "register_operand" "=r")
        (and:SI (match_operand:SI 1 "register_operand" "r")
                (const_int 1)))]
  ""
  "andi\t%0, %1, 1"
  [(set_attr "type" "arith")])
