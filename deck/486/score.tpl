{assign var="score" value=6*7}
{assign var="word" value="RaceCar"}
{assign var="lowerWord" value=$word|lower}
{assign var="nums" value=[5,1,9,3,7,2]}

{function name="fibonacci" n=8}
  {assign var="a" value=0}
  {assign var="b" value=1}
  {for $i=1 to $n}{$a}{if !$i@last},{/if}{assign var="next" value=$a+$b}{assign var="a" value=$b}{assign var="b" value=$next}{/for}
{/function}

{function name="is_prime" n=29}
  {assign var="prime" value=true}
  {if $n < 2}{assign var="prime" value=false}{/if}
  {for $d=2 to $n-1}
    {if $d*$d <= $n && ($n % $d) == 0}{assign var="prime" value=false}{break}{/if}
  {/for}
  {if $prime}true{else}false{/if}
{/function}

{function name="factorial" n=6}
  {assign var="acc" value=1}
  {for $i=2 to $n}{assign var="acc" value=$acc*$i}{/for}
  {$acc}
{/function}

{function name="guess_check" guess=35 secret=42}
  {if $guess < $secret}higher{elseif $guess > $secret}lower{else}correct{/if}
{/function}

{function name="calc" a=84 op="/" b=2}
  {if $op == "+"}{$a + $b}
  {elseif $op == "-"}{$a - $b}
  {elseif $op == "*"}{$a * $b}
  {elseif $op == "/" && $b != 0}{$a / $b}
  {else}error{/if}
{/function}

<dl class="syntax42">
  <dt>Score</dt><dd>{$score}</dd>
  <dt>Fibonacci</dt><dd>{fibonacci n=8}</dd>
  <dt>Prime(29)</dt><dd>{is_prime n=29}</dd>
  <dt>Palindrome</dt><dd>{if $lowerWord == $lowerWord|strrev}true{else}false{/if}</dd>
  <dt>Factorial(6)</dt><dd>{factorial n=6}</dd>
  <dt>Reverse</dt><dd>{"syntax42"|strrev}</dd>
  <dt>Guess(35)</dt><dd>{guess_check guess=35 secret=$score}</dd>
  <dt>Min/Max</dt><dd>{$nums|@min} / {$nums|@max}</dd>
  <dt>100C to F</dt><dd>{math equation="c * 9 / 5 + 32" c=100}</dd>
  <dt>Parity(42)</dt><dd>{if $score % 2 == 0}even{else}odd{/if}</dd>
  <dt>Calc</dt><dd>{calc a=84 op="/" b=2}</dd>
</dl>
