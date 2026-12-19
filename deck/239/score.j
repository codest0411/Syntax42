.class public Score
.super java/lang/Object

.method public <init>()V
    aload_0
    invokespecial java/lang/Object/<init>()V
    return
.end method

.method public static multiply(II)I
    .limit stack 2
    .limit locals 2
    iload_0
    iload_1
    imul
    ireturn
.end method

.method public static factorial(I)I
    .limit stack 3
    .limit locals 3
    iconst_1
    istore_1
    iconst_2
    istore_2
LoopStart:
    iload_2
    iload_0
    if_icmpgt LoopEnd
    iload_1
    iload_2
    imul
    istore_1
    iinc 2 1
    goto LoopStart
LoopEnd:
    iload_1
    ireturn
.end method

.method public static gcd(II)I
    .limit stack 3
    .limit locals 3
GcdLoop:
    iload_1
    ifeq GcdDone
    iload_0
    iload_1
    irem
    istore_2
    iload_1
    istore_0
    iload_2
    istore_1
    goto GcdLoop
GcdDone:
    iload_0
    ireturn
.end method

.method public static isEven(I)I
    .limit stack 2
    .limit locals 1
    iload_0
    iconst_1
    iand
    iconst_1
    ixor
    ireturn
.end method

.method public static cToF(I)I
    .limit stack 2
    .limit locals 1
    iload_0
    bipush 9
    imul
    iconst_5
    idiv
    bipush 32
    iadd
    ireturn
.end method

.method public static main([Ljava/lang/String;)V
    .limit stack 3
    .limit locals 1
    getstatic java/lang/System/out Ljava/io/PrintStream;
    bipush 6
    bipush 7
    invokestatic Score/multiply(II)I
    invokevirtual java/io/PrintStream/println(I)V

    getstatic java/lang/System/out Ljava/io/PrintStream;
    bipush 6
    invokestatic Score/factorial(I)I
    invokevirtual java/io/PrintStream/println(I)V

    getstatic java/lang/System/out Ljava/io/PrintStream;
    bipush 42
    bipush 18
    invokestatic Score/gcd(II)I
    invokevirtual java/io/PrintStream/println(I)V
    return
.end method
