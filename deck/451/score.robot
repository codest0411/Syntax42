*** Settings ***
Library    Collections
Library    String

*** Variables ***
${TARGET}         42
@{SAMPLE_NUMS}    5    1    9    3    7    2

*** Keywords ***
Compute Score
    ${val}=    Evaluate    6 * 7
    RETURN    ${val}

Fibonacci
    [Arguments]    ${n}
    ${seq}=    Create List
    ${a}=    Set Variable    ${0}
    ${b}=    Set Variable    ${1}
    FOR    ${i}    IN RANGE    ${n}
        Append To List    ${seq}    ${a}
        ${next}=    Evaluate    ${a} + ${b}
        ${a}=    Set Variable    ${b}
        ${b}=    Set Variable    ${next}
    END
    RETURN    ${seq}

Is Prime
    [Arguments]    ${n}
    IF    ${n} < 2
        RETURN    ${False}
    END
    ${res}=    Evaluate    all(${n} % d != 0 for d in range(2, int(${n} ** 0.5) + 1))
    RETURN    ${res}

Is Palindrome
    [Arguments]    ${text}
    ${clean}=    Convert To Lower Case    ${text}
    ${rev}=    Evaluate    $clean[::-1]
    ${eq}=    Evaluate    $clean == $rev
    RETURN    ${eq}

Factorial
    [Arguments]    ${n}
    ${acc}=    Set Variable    ${1}
    FOR    ${i}    IN RANGE    2    ${n + 1}
        ${acc}=    Evaluate    ${acc} * ${i}
    END
    RETURN    ${acc}

Binary To Decimal
    [Arguments]    ${bits}
    ${dec}=    Evaluate    int($bits, 2)
    RETURN    ${dec}

Guess Check
    [Arguments]    ${guess}    ${secret}=${TARGET}
    IF    ${guess} < ${secret}
        RETURN    higher
    ELSE IF    ${guess} > ${secret}
        RETURN    lower
    END
    RETURN    correct

Calculate
    [Arguments]    ${a}    ${op}    ${b}
    IF    '${op}' == '+'
        ${r}=    Evaluate    ${a} + ${b}
    ELSE IF    '${op}' == '-'
        ${r}=    Evaluate    ${a} - ${b}
    ELSE IF    '${op}' == '*'
        ${r}=    Evaluate    ${a} * ${b}
    ELSE IF    '${op}' == '/'
        ${r}=    Evaluate    ${a} / ${b}
    ELSE
        Fail    Unsupported operator: ${op}
    END
    RETURN    ${r}

*** Test Cases ***
Verify Syntax42 Challenges
    ${s}=    Compute Score
    Should Be Equal As Integers    ${s}    42
    ${fib}=    Fibonacci    7
    Should Be Equal As Integers    ${fib}[-1]    8
    ${prime}=    Is Prime    29
    Should Be True    ${prime}
    ${pal}=    Is Palindrome    RaceCar
    Should Be True    ${pal}
    ${fact}=    Factorial    6
    Should Be Equal As Integers    ${fact}    720
    ${dec}=    Binary To Decimal    101010
    Should Be Equal As Integers    ${dec}    42
    ${sorted}=    Copy List    ${SAMPLE_NUMS}
    Sort List    ${sorted}
    ${min}=    Evaluate    min([5, 1, 9, 3, 7, 2])
    ${max}=    Evaluate    max([5, 1, 9, 3, 7, 2])
    ${gcd}=    Evaluate    __import__('math').gcd(42, 30)
    ${hint}=    Guess Check    35
    ${freq}=    Evaluate    {c: 'syntax42'.count(c) for c in 'syntax42'}
    ${f}=    Evaluate    round(100 * 9 / 5 + 32, 2)
    ${parity}=    Evaluate    'even' if 42 % 2 == 0 else 'odd'
    ${calc}=    Calculate    48    -    6
    Should Be Equal As Integers    ${calc}    42
    Log Many    ${sorted}    ${min}    ${max}    ${gcd}    ${hint}    ${freq}    ${f}    ${parity}
