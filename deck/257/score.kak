# Syntax42 - KakouneScript

declare-option int syntax42_target 42
declare-option str syntax42_last_result ""

define-command -params 2 syntax42-mul %{
    evaluate-commands %sh{
        res=$(( $1 * $2 ))
        printf 'set-option global syntax42_last_result "%s"\n' "$res"
        printf 'echo -markup "{Information}6 * 7 = %s"\n' "$res"
    }
}

define-command -params 1 syntax42-fib %{
    evaluate-commands %sh{
        out=$(awk -v n="$1" 'BEGIN{a=0;b=1;for(i=0;i<n;i++){printf "%d ",a;t=a+b;a=b;b=t}}')
        printf 'echo -debug "fib(%s) = %s"\n' "$1" "$out"
    }
}

define-command -params 1 syntax42-prime %{
    evaluate-commands %sh{
        res=$(awk -v n="$1" 'BEGIN{ok=(n>=2);for(d=2;d*d<=n;d++)if(n%d==0)ok=0;print(ok?"prime":"composite")}')
        printf 'echo -markup "{Information}%s is %s"\n' "$1" "$res"
    }
}

define-command -params 1 syntax42-guess %{
    evaluate-commands %sh{
        t="$kak_opt_syntax42_target"
        if [ "$1" -lt "$t" ]; then msg="higher"
        elif [ "$1" -gt "$t" ]; then msg="lower"
        else msg="correct"; fi
        printf 'echo -markup "{Information}guess %s: %s"\n' "$1" "$msg"
    }
}

define-command -params 1 syntax42-parity %{
    evaluate-commands %sh{
        if [ $(( $1 % 2 )) -eq 0 ]; then p="even"; else p="odd"; fi
        printf 'echo -debug "%s is %s"\n' "$1" "$p"
    }
}

hook global KakBegin .* %{
    syntax42-mul 6 7
    syntax42-parity 42
}
