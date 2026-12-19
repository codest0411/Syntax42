keys
    * + - /
end keys

define expr
    [number] [op] [number]
  | [number]
end define

define op
    '+ | '- | '* | '/
end define

define program
    [repeat expr]
end define

function main
    replace [program]
        P [program]
    by
        P [foldMultiply]
          [foldAdd]
          [foldSubtract]
          [foldDivide]
end function

rule foldMultiply
    replace [expr]
        A [number] '* B [number]
    construct Result [number]
        A [* B]
    by
        Result
end rule

rule foldAdd
    replace [expr]
        A [number] '+ B [number]
    construct Result [number]
        A [+ B]
    by
        Result
end rule

rule foldSubtract
    replace [expr]
        A [number] '- B [number]
    construct Result [number]
        A [- B]
    by
        Result
end rule

rule foldDivide
    replace [expr]
        A [number] '/ B [number]
    where not
        B [= 0]
    construct Result [number]
        A [/ B]
    by
        Result
end rule
