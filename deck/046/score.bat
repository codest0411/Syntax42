@echo off
setlocal enabledelayedexpansion

set /a ans=6*7
echo 1) 6*7 = %ans%

call :fib 8 fib_res
echo 2) fib(8) = %fib_res%

call :is_prime 17 prime_res
echo 3) is_prime(17) = %prime_res%

call :reverse "racecar" rev_res
set "pal_res=false"
if /i "racecar"=="!rev_res!" set "pal_res=true"
echo 4) palindrome(racecar) = !pal_res!

call :factorial 6 fact_res
echo 5) factorial(6) = %fact_res%

call :reverse "syntax" rev_word
echo 6) reverse(syntax) = %rev_word%

call :bin2dec "101010" bin_res
echo 7) bin2dec(101010) = %bin_res%

call :sort_five 42 7 19 3 25 sorted_res
echo 8) sorted = %sorted_res%

call :gcd 42 30 gcd_res
echo 9) gcd(42,30) = %gcd_res%

call :guess_check 30 42 guess_res
echo 10) guess(30,42) = %guess_res%

call :minmax 42 7 19 3 25 min_v max_v
echo 11) min=%min_v% max=%max_v%

call :char_freq "banana" a freq_a
echo 12) freq(a in banana) = %freq_a%

set /a ftemp=(25*9/5)+32
echo 13) 25C = %ftemp%F

set /a parity=ans%%2
if %parity%==0 (echo 14. 42 is even) else (echo 14. 42 is odd)

call :calc 6 7 mul calc_res
echo 15) calc(6*7) = %calc_res%
exit /b 0

:fib
set /a n=%~1, a=0, b=1
for /l %%i in (1,1,%n%) do (
    set /a nxt=a+b, a=b, b=nxt
)
set "%~2=%a%"
exit /b 0

:is_prime
set /a n=%~1
if %n% lss 2 (set "%~2=false" & exit /b 0)
set /a d=2
:prime_loop
set /a sq=d*d
if %sq% gtr %n% (set "%~2=true" & exit /b 0)
set /a r=n%%d
if %r%==0 (set "%~2=false" & exit /b 0)
set /a d+=1
goto prime_loop

:reverse
set "s=%~1"
set "out="
:rev_loop
if not defined s (set "%~2=%out%" & exit /b 0)
set "out=!s:~0,1!!out!"
set "s=!s:~1!"
goto rev_loop

:factorial
set /a n=%~1, acc=1
for /l %%i in (2,1,%n%) do set /a acc*=%%i
set "%~2=%acc%"
exit /b 0

:bin2dec
set "b=%~1"
set /a val=0
:bin_loop
if not defined b (set "%~2=%val%" & exit /b 0)
set "bit=!b:~0,1!"
set /a val=val*2+bit
set "b=!b:~1!"
goto bin_loop

:sort_five
set /a a0=%~1, a1=%~2, a2=%~3, a3=%~4, a4=%~5
for /l %%i in (0,1,3) do (
    for /l %%j in (0,1,3) do (
        set /a k=%%j+1
        call set "vj=%%a%%j%%"
        call set "vk=%%a!k!%%"
        if !vj! gtr !vk! (
            set "a%%j=!vk!"
            set "a!k!=!vj!"
        )
    )
)
set "%~6=%a0% %a1% %a2% %a3% %a4%"
exit /b 0

:gcd
set /a a=%~1, b=%~2
:gcd_loop
if %b%==0 (set "%~3=%a%" & exit /b 0)
set /a t=a%%b, a=b, b=t
goto gcd_loop

:guess_check
if %~1 lss %~2 (set "%~3=higher" & exit /b 0)
if %~1 gtr %~2 (set "%~3=lower" & exit /b 0)
set "%~3=correct"
exit /b 0

:minmax
set /a lo=%~1, hi=%~1
for %%x in (%~1 %~2 %~3 %~4 %~5) do (
    if %%x lss !lo! set /a lo=%%x
    if %%x gtr !hi! set /a hi=%%x
)
set "%~6=%lo%"
set "%~7=%hi%"
exit /b 0

:char_freq
set "s=%~1"
set "target=%~2"
set /a cnt=0
:cf_loop
if not defined s (set "%~3=%cnt%" & exit /b 0)
if "!s:~0,1!"=="%target%" set /a cnt+=1
set "s=!s:~1!"
goto cf_loop

:calc
if "%~3"=="add" set /a res=%~1+%~2
if "%~3"=="sub" set /a res=%~1-%~2
if "%~3"=="mul" set /a res=%~1*%~2
if "%~3"=="div" if not %~2==0 set /a res=%~1/%~2
set "%~4=%res%"
exit /b 0
