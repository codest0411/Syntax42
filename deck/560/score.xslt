<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:s42="urn:syntax42"
                exclude-result-prefixes="xs s42">
  <xsl:output method="xml" indent="yes"/>

  <xsl:function name="s42:fib" as="xs:integer">
    <xsl:param name="n" as="xs:integer"/>
    <xsl:sequence select="if ($n &lt; 2) then $n else s42:fib($n - 1) + s42:fib($n - 2)"/>
  </xsl:function>

  <xsl:function name="s42:is-prime" as="xs:boolean">
    <xsl:param name="n" as="xs:integer"/>
    <xsl:sequence select="$n ge 2 and empty((2 to ($n - 1))[. * . le $n and $n mod . = 0])"/>
  </xsl:function>

  <xsl:function name="s42:reverse" as="xs:string">
    <xsl:param name="s" as="xs:string"/>
    <xsl:sequence select="codepoints-to-string(reverse(string-to-codepoints($s)))"/>
  </xsl:function>

  <xsl:function name="s42:factorial" as="xs:integer">
    <xsl:param name="n" as="xs:integer"/>
    <xsl:sequence select="if ($n le 1) then 1 else $n * s42:factorial($n - 1)"/>
  </xsl:function>

  <xsl:function name="s42:gcd" as="xs:integer">
    <xsl:param name="a" as="xs:integer"/>
    <xsl:param name="b" as="xs:integer"/>
    <xsl:sequence select="if ($b = 0) then abs($a) else s42:gcd($b, $a mod $b)"/>
  </xsl:function>

  <xsl:function name="s42:guess-check" as="xs:string">
    <xsl:param name="secret" as="xs:integer"/>
    <xsl:param name="guess" as="xs:integer"/>
    <xsl:sequence select="if ($guess lt $secret) then 'higher' else if ($guess gt $secret) then 'lower' else 'correct'"/>
  </xsl:function>

  <xsl:function name="s42:calc" as="xs:double">
    <xsl:param name="a" as="xs:double"/>
    <xsl:param name="b" as="xs:double"/>
    <xsl:param name="op" as="xs:string"/>
    <xsl:sequence select="
      if ($op = '+') then $a + $b
      else if ($op = '-') then $a - $b
      else if ($op = '*') then $a * $b
      else if ($op = '/' and $b != 0) then $a div $b
      else 0"/>
  </xsl:function>

  <xsl:template match="/">
    <xsl:variable name="nums" select="(9, 2, 7, 4)"/>
    <syntax42 score="{6 * 7}"
              fib7="{s42:fib(7)}"
              prime29="{s42:is-prime(29)}"
              palindrome="{lower-case('radar') = lower-case(s42:reverse('radar'))}"
              factorial5="{s42:factorial(5)}"
              reversed="{s42:reverse('syntax')}"
              gcd="{s42:gcd(42, 30)}"
              guess="{s42:guess-check(42, 30)}"
              min="{min($nums)}"
              max="{max($nums)}"
              c2f="{100 * 9 div 5 + 32}"
              parity="{if (42 mod 2 = 0) then 'even' else 'odd'}"
              calc="{s42:calc(6, 7, '*')}">
      <sorted>
        <xsl:for-each select="$nums">
          <xsl:sort select="." data-type="number" order="ascending"/>
          <n><xsl:value-of select="."/></n>
        </xsl:for-each>
      </sorted>
      <freq>
        <xsl:for-each-group select="for $cp in string-to-codepoints('syntax') return codepoints-to-string($cp)" group-by=".">
          <ch key="{current-grouping-key()}" count="{count(current-group())}"/>
        </xsl:for-each-group>
      </freq>
    </syntax42>
  </xsl:template>
</xsl:stylesheet>
