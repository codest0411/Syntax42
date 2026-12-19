function Get-Fib([int]$n) {
    $a = 0; $b = 1
    for ($i = 0; $i -lt $n; $i++) { $a, $b = $b, ($a + $b) }
    return $a
}

function Test-Prime([int]$n) {
    if ($n -lt 2) { return $false }
    for ($d = 2; $d * $d -le $n; $d++) { if ($n % $d -eq 0) { return $false } }
    return $true
}

function Get-Reversed([string]$s) {
    $chars = $s.ToCharArray()
    [array]::Reverse($chars)
    return -join $chars
}

function Test-Palindrome([string]$s) { return $s -ceq (Get-Reversed $s) }

function Get-Factorial([int]$n) {
    [long]$r = 1
    for ($i = 2; $i -le $n; $i++) { $r *= $i }
    return $r
}

function ConvertFrom-Binary([string]$b) { return [Convert]::ToInt32($b, 2) }
function Sort-Nums([int[]]$arr) { return ($arr | Sort-Object) }

function Get-Gcd([int]$a, [int]$b) {
    while ($b -ne 0) { $a, $b = $b, ($a % $b) }
    return $a
}

function Test-Guess([int]$g, [int]$target) {
    if ($g -lt $target) { 'higher' } elseif ($g -gt $target) { 'lower' } else { 'correct' }
}

function Get-MinMax([int[]]$arr) {
    $m = $arr | Measure-Object -Minimum -Maximum
    return @($m.Minimum, $m.Maximum)
}

function Get-CharFreq([string]$s) {
    $freq = @{}
    foreach ($c in $s.ToCharArray()) { $freq["$c"] = 1 + [int]$freq["$c"] }
    return $freq
}

function ConvertTo-Fahrenheit([double]$c) { return $c * 9 / 5 + 32 }
function ConvertTo-Celsius([double]$f) { return ($f - 32) * 5 / 9 }
function Get-Parity([int]$n) { if ($n % 2 -eq 0) { 'even' } else { 'odd' } }

function Invoke-Calc([double]$a, [double]$b, [string]$op) {
    switch ($op) {
        '+' { $a + $b }
        '-' { $a - $b }
        '*' { $a * $b }
        '/' { if ($b -ne 0) { $a / $b } else { [double]::NaN } }
    }
}

$nums = @(9, 2, 7, 4, 1)
$lo, $hi = Get-MinMax $nums
$cf = Get-CharFreq 'syntax42'
Write-Output ("score=" + (6 * 7) + " fib=" + (Get-Fib 10) + " prime=" + (Test-Prime 29))
Write-Output ("pal=" + (Test-Palindrome 'radar') + " fact=" + (Get-Factorial 6) + " rev=" + (Get-Reversed 'ps42'))
Write-Output ("bin=" + (ConvertFrom-Binary '101010') + " sorted=" + ((Sort-Nums $nums) -join ',') + " gcd=" + (Get-Gcd 48 18))
Write-Output ("guess=" + (Test-Guess 40 42) + " min=$lo max=$hi freq_4=" + $cf['4'])
Write-Output ("c2f=" + (ConvertTo-Fahrenheit 100) + " f2c=" + (ConvertTo-Celsius 212) + " parity=" + (Get-Parity 42) + " calc=" + (Invoke-Calc 21 2 '*'))
