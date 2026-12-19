syntax42_is_prime:
  type: procedure
  definitions: n
  script:
    - if <[n]> < 2:
      - determine false
    - define d 2
    - while <[d].mul[<[d]>]> <= <[n]>:
      - if <[n].mod[<[d]>]> == 0:
        - determine false
      - define d:+:1
    - determine true

syntax42_fib:
  type: procedure
  definitions: count
  script:
    - define seq <list>
    - define a 0
    - define b 1
    - repeat <[count]>:
      - define seq:->:<[a]>
      - define next <[a].add[<[b]>]>
      - define a <[b]>
      - define b <[next]>
    - determine <[seq]>

syntax42_gcd:
  type: procedure
  definitions: a|b
  script:
    - while <[b]> != 0:
      - define t <[a].mod[<[b]>]>
      - define a <[b]>
      - define b <[t]>
    - determine <[a]>

syntax42_calc:
  type: procedure
  definitions: op|a|b
  script:
    - choose <[op]>:
      - case +:
        - determine <[a].add[<[b]>]>
      - case -:
        - determine <[a].sub[<[b]>]>
      - case *:
        - determine <[a].mul[<[b]>]>
      - case /:
        - determine <[b].equals[0].if_true[0].if_false[<[a].div[<[b]>]>]>

syntax42_runner:
  type: task
  script:
    - define answer <element[6].mul[7]>
    - define nums <list[9|2|7|4|1]>
    - define sorted <[nums].numerical>
    - define word radar
    - define pal <[word].equals[<[word].reverse>]>
    - define temp_f <element[100].mul[9].div[5].add[32]>
    - define parity <[answer].mod[2].equals[0].if_true[even].if_false[odd]>
    - narrate "42=<[answer]> fib=<proc[syntax42_fib].context[8].comma_separated> prime=<proc[syntax42_is_prime].context[29]>"
    - narrate "pal=<[pal]> sorted=<[sorted].comma_separated> gcd=<proc[syntax42_gcd].context[84|30]> f=<[temp_f]> parity=<[parity]> calc=<proc[syntax42_calc].context[*|6|7]>"
