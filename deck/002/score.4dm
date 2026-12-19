Function answer42() -> $result : Integer
	$result:=6*7

Function fibonacci($count : Integer) -> $seq : Collection
	$seq:=New collection
	var $a; $b; $next; $i : Integer
	$a:=0
	$b:=1
	For ($i; 1; $count)
		$seq.push($a)
		$next:=$a+$b
		$a:=$b
		$b:=$next
	End for

Function isPrime($n : Integer) -> $ok : Boolean
	If ($n<2)
		return False
	End if
	var $d : Integer
	$d:=2
	While ($d*$d<=$n)
		If ($n%$d=0)
			return False
		End if
		$d:=$d+1
	End while
	$ok:=True

Function reverseString($text : Text) -> $out : Text
	var $i : Integer
	$out:=""
	For ($i; Length($text); 1; -1)
		$out:=$out+Substring($text; $i; 1)
	End for

Function isPalindrome($text : Text) -> $ok : Boolean
	var $lower : Text
	$lower:=Lowercase($text)
	$ok:=($lower=This.reverseString($lower))

Function factorial($n : Integer) -> $acc : Integer
	var $i : Integer
	$acc:=1
	For ($i; 2; $n)
		$acc:=$acc*$i
	End for

Function binaryToDecimal($bits : Text) -> $val : Integer
	var $i : Integer
	$val:=0
	For ($i; 1; Length($bits))
		$val:=($val*2)+Num(Substring($bits; $i; 1)="1")
	End for

Function sortNumbers($items : Collection) -> $sorted : Collection
	$sorted:=$items.copy().sort()

Function gcd($a : Integer; $b : Integer) -> $res : Integer
	var $tmp : Integer
	While ($b#0)
		$tmp:=$a%$b
		$a:=$b
		$b:=$tmp
	End while
	$res:=$a

Function guessCheck($guess : Integer; $target : Integer) -> $hint : Text
	Case of
		: ($guess<$target)
			$hint:="higher"
		: ($guess>$target)
			$hint:="lower"
	Else
		$hint:="correct"
	End case

Function arrayMinMax($items : Collection) -> $bounds : Object
	$bounds:=New object("min"; $items.min(); "max"; $items.max())

Function charFrequency($text : Text) -> $counts : Object
	var $i : Integer
	var $ch : Text
	$counts:=New object
	For ($i; 1; Length($text))
		$ch:=Substring($text; $i; 1)
		If ($counts[$ch]=Null)
			$counts[$ch]:=1
		Else
			$counts[$ch]:=$counts[$ch]+1
		End if
	End for

Function celsiusToFahrenheit($c : Real) -> $f : Real
	$f:=($c*9/5)+32

Function fahrenheitToCelsius($f : Real) -> $c : Real
	$c:=($f-32)*5/9

Function evenOrOdd($n : Integer) -> $label : Text
	$label:=($n%2=0) ? "even" : "odd"

Function calculate($a : Real; $b : Real; $op : Text) -> $out : Real
	Case of
		: ($op="+")
			$out:=$a+$b
		: ($op="-")
			$out:=$a-$b
		: ($op="*")
			$out:=$a*$b
		: (($op="/") & ($b#0))
			$out:=$a/$b
	Else
		$out:=0
	End case
