<#assign answer = 6 * 7>
<#function fib n>
  <#if n <= 1><#return n></#if>
  <#return fib(n - 1) + fib(n - 2)>
</#function>
<#function isPrime n>
  <#if n < 2><#return false></#if>
  <#list 2..n as d>
    <#if (d * d) gt n><#break></#if>
    <#if n % d == 0><#return false></#if>
  </#list>
  <#return true>
</#function>
<#function reverseStr s>
  <#local out = "">
  <#list (s?length - 1)..0 as i><#local out = out + s[i]></#list>
  <#return out>
</#function>
<#function factorial n>
  <#local acc = 1>
  <#if n gt 1><#list 2..n as i><#local acc = acc * i></#list></#if>
  <#return acc>
</#function>
<#function binToDec bits>
  <#local acc = 0>
  <#list 0..(bits?length - 1) as i>
    <#local acc = acc * 2 + (bits[i] == "1")?then(1, 0)>
  </#list>
  <#return acc>
</#function>
<#function gcd a b>
  <#if b == 0><#return a></#if>
  <#return gcd(b, a % b)>
</#function>
<#function guessCheck secret guess>
  <#if guess lt secret><#return "higher">
  <#elseif guess gt secret><#return "lower">
  <#else><#return "correct"></#if>
</#function>
<#function calc op a b>
  <#switch op>
    <#case "+"><#return a + b>
    <#case "-"><#return a - b>
    <#case "*"><#return a * b>
    <#case "/"><#return (b == 0)?then(0, a / b)>
    <#default><#return 0>
  </#switch>
</#function>
<#assign nums = [42, 7, 19, 3, 25]?sort>
<section class="syntax42">
  <p>Answer: ${answer}</p>
  <p>Fib(8): ${fib(8)} | Prime(29): ${isPrime(29)?c}</p>
  <p>Palindrome: ${("racecar" == reverseStr("racecar"))?c}</p>
  <p>Factorial(6): ${factorial(6)} | Bin(101010): ${binToDec("101010")}</p>
  <p>Sorted: ${nums?join(", ")} | Min/Max: ${nums?first}/${nums?last}</p>
  <p>GCD(84,30): ${gcd(84, 30)} | Guess(30): ${guessCheck(answer, 30)}</p>
  <p>20C -> ${20 * 9 / 5 + 32}F | 42 is ${(answer % 2 == 0)?then("even", "odd")}</p>
  <p>Calc: ${calc("*", 6, 7)}</p>
</section>
