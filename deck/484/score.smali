.class public LSyntax42;
.super Ljava/lang/Object;

.method public static score()I
    .registers 2
    const/16 v0, 0x6
    mul-int/lit8 v1, v0, 0x7
    return v1
.end method

.method public static fibonacci(I)I
    .registers 5
    const/4 v0, 0x0
    const/4 v1, 0x1
    const/4 v2, 0x0
    :loop
    if-ge v2, p0, :done
    add-int v3, v0, v1
    move v0, v1
    move v1, v3
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    return v0
.end method

.method public static isPrime(I)Z
    .registers 5
    const/4 v0, 0x2
    if-ge p0, v0, :check
    const/4 v1, 0x0
    return v1
    :check
    mul-int v1, v0, v0
    if-gt v1, p0, :is_true
    rem-int v2, p0, v0
    if-eqz v2, :not_prime
    add-int/lit8 v0, v0, 0x1
    goto :check
    :not_prime
    const/4 v1, 0x0
    return v1
    :is_true
    const/4 v1, 0x1
    return v1
.end method

.method public static factorial(I)I
    .registers 4
    const/4 v0, 0x1
    const/4 v1, 0x2
    :loop
    if-gt v1, p0, :done
    mul-int v0, v0, v1
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :done
    return v0
.end method

.method public static gcd(II)I
    .registers 4
    :loop
    if-eqz p1, :done
    rem-int v0, p0, p1
    move p0, p1
    move p1, v0
    goto :loop
    :done
    return p0
.end method

.method public static isEven(I)Z
    .registers 3
    and-int/lit8 v0, p0, 0x1
    if-nez v0, :odd
    const/4 v1, 0x1
    return v1
    :odd
    const/4 v1, 0x0
    return v1
.end method

.method public static cToF(I)I
    .registers 3
    mul-int/lit8 v0, p0, 0x9
    div-int/lit8 v0, v0, 0x5
    add-int/lit8 v0, v0, 0x20
    return v0
.end method
