<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step xmlns:p="http://www.w3.org/ns/xproc"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                version="3.0"
                name="syntax42">
  <p:input port="source">
    <p:inline>
      <challenges number="42" secret="42" guess="30" celsius="100" a="6" b="7" op="*" text="radar">
        <item>9</item><item>2</item><item>7</item><item>4</item>
      </challenges>
    </p:inline>
  </p:input>
  <p:output port="result"/>

  <p:variable name="score" select="6 * 7"/>
  <p:variable name="num" select="xs:integer(/challenges/@number)"/>
  <p:variable name="secret" select="xs:integer(/challenges/@secret)"/>
  <p:variable name="guess" select="xs:integer(/challenges/@guess)"/>
  <p:variable name="celsius" select="xs:double(/challenges/@celsius)"/>
  <p:variable name="text" select="string(/challenges/@text)"/>
  <p:variable name="reversed" select="codepoints-to-string(reverse(string-to-codepoints($text)))"/>
  <p:variable name="parity" select="if ($num mod 2 = 0) then 'even' else 'odd'"/>
  <p:variable name="hint" select="if ($guess lt $secret) then 'higher' else if ($guess gt $secret) then 'lower' else 'correct'"/>
  <p:variable name="fahrenheit" select="$celsius * 9 div 5 + 32"/>
  <p:variable name="minVal" select="min(/challenges/item/xs:integer(.))"/>
  <p:variable name="maxVal" select="max(/challenges/item/xs:integer(.))"/>
  <p:variable name="sorted" select="string-join(for $x in /challenges/item/xs:integer(.) order by $x return string($x), ',')"/>

  <p:add-attribute match="/challenges" attribute-name="score" attribute-value="{$score}"/>
  <p:add-attribute match="/challenges" attribute-name="parity" attribute-value="{$parity}"/>
  <p:add-attribute match="/challenges" attribute-name="hint" attribute-value="{$hint}"/>
  <p:add-attribute match="/challenges" attribute-name="reversed" attribute-value="{$reversed}"/>
  <p:add-attribute match="/challenges" attribute-name="palindrome" attribute-value="{$text = $reversed}"/>
  <p:add-attribute match="/challenges" attribute-name="fahrenheit" attribute-value="{$fahrenheit}"/>
  <p:add-attribute match="/challenges" attribute-name="minmax" attribute-value="{$minVal || ',' || $maxVal}"/>
  <p:add-attribute match="/challenges" attribute-name="sorted" attribute-value="{$sorted}"/>

  <p:choose>
    <p:when test="/challenges/@op = '*'">
      <p:add-attribute match="/challenges" attribute-name="calc" attribute-value="{xs:double(/challenges/@a) * xs:double(/challenges/@b)}"/>
    </p:when>
    <p:when test="/challenges/@op = '+'">
      <p:add-attribute match="/challenges" attribute-name="calc" attribute-value="{xs:double(/challenges/@a) + xs:double(/challenges/@b)}"/>
    </p:when>
    <p:otherwise>
      <p:add-attribute match="/challenges" attribute-name="calc" attribute-value="0"/>
    </p:otherwise>
  </p:choose>
</p:declare-step>
