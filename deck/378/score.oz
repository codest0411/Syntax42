functor
import
   System
define
   fun {Fib N}
      fun {Loop I A B} if I == 0 then A else {Loop I-1 B A+B} end end
   in {Loop N 0 1} end

   fun {IsPrime N}
      fun {Check D}
         if D * D > N then true
         elseif N mod D == 0 then false
         else {Check D + 1} end
      end
   in N >= 2 andthen {Check 2} end

   fun {ReverseStr S} {List.reverse S} end
   fun {IsPalindrome S} S == {ReverseStr S} end
   fun {Factorial N} if N =< 1 then 1 else N * {Factorial N - 1} end end

   fun {BinToDec S}
      {FoldL S fun {$ Acc C} Acc * 2 + (C - &0) end 0}
   end

   fun {SortList L} {Sort L Value.'<'} end
   fun {Gcd A B} if B == 0 then A else {Gcd B (A mod B)} end end

   fun {GuessCheck G T}
      if G < T then "higher" elseif G > T then "lower" else "correct" end
   end

   fun {MinMax L}
      {FoldL L.2 fun {$ Min#Max X} {Min X Min}#{Max X Max} end L.1#L.1}
   end

   fun {CharFreq S}
      D = {Dictionary.new}
   in
      for C in S do {Dictionary.put D C ({Dictionary.condGet D C 0} + 1)} end
      {Dictionary.entries D}
   end

   fun {CtoF C} {Int.toFloat C} * 9.0 / 5.0 + 32.0 end
   fun {FtoC F} (F - 32.0) * 5.0 / 9.0 end
   fun {EvenOrOdd N} if N mod 2 == 0 then "even" else "odd" end end

   fun {Calc A B Op}
      case Op of '+' then A + B [] '-' then A - B [] '*' then A * B
      [] '/' then if B \= 0 then A div B else 0 end end
   end

   Lo#Hi = {MinMax [9 2 7 4 1]}
in
   {System.showInfo "score="#(6 * 7)#" fib="#{Fib 10}#" prime="#{IsPrime 29}}
   {System.showInfo "pal="#{IsPalindrome "radar"}#" fact="#{Factorial 6}#" rev="#{ReverseStr "oz42"}}
   {System.showInfo "bin="#{BinToDec "101010"}#" sorted="#({SortList [9 2 7 4 1]}.1)#" gcd="#{Gcd 48 18}}
   {System.showInfo "guess="#{GuessCheck 50 42}#" min="#Lo#" max="#Hi}
   {System.showInfo "c2f="#{CtoF 100}#" f2c="#{FtoC 212.0}#" parity="#{EvenOrOdd 42}#" calc="#{Calc 84 2 '/'}}
   {System.show {CharFreq "syntax42"}}
   {System.exit 0}
end
