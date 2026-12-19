.assembly extern mscorlib {}
.assembly Syntax42 {}

.class public auto ansi beforefieldinit Syntax42 extends [mscorlib]System.Object
{
  .method public static int32 Answer42() cil managed
  {
    .maxstack 2
    ldc.i4.6
    ldc.i4.7
    mul
    ret
  }

  .method public static int32 Fib(int32 n) cil managed
  {
    .maxstack 3
    .locals init (int32 a, int32 b, int32 i, int32 nxt)
    ldc.i4.0
    stloc.0
    ldc.i4.1
    stloc.1
    ldc.i4.0
    stloc.2
    br.s L_COND
  L_LOOP:
    ldloc.0
    ldloc.1
    add
    stloc.3
    ldloc.1
    stloc.0
    ldloc.3
    stloc.1
    ldloc.2
    ldc.i4.1
    add
    stloc.2
  L_COND:
    ldloc.2
    ldarg.0
    blt.s L_LOOP
    ldloc.0
    ret
  }

  .method public static int32 Factorial(int32 n) cil managed
  {
    .maxstack 2
    .locals init (int32 acc, int32 i)
    ldc.i4.1
    stloc.0
    ldc.i4.2
    stloc.1
    br.s L_FCOND
  L_FLOOP:
    ldloc.0
    ldloc.1
    mul
    stloc.0
    ldloc.1
    ldc.i4.1
    add
    stloc.1
  L_FCOND:
    ldloc.1
    ldarg.0
    ble.s L_FLOOP
    ldloc.0
    ret
  }

  .method public static int32 Gcd(int32 a, int32 b) cil managed
  {
    .maxstack 2
    .locals init (int32 t)
  L_GLOOP:
    ldarg.1
    brfalse.s L_GDONE
    ldarg.0
    ldarg.1
    rem
    stloc.0
    ldarg.1
    starg.s 0
    ldloc.0
    starg.s 1
    br.s L_GLOOP
  L_GDONE:
    ldarg.0
    ret
  }

  .method public static bool IsEven(int32 n) cil managed
  {
    .maxstack 2
    ldarg.0
    ldc.i4.2
    rem
    ldc.i4.0
    ceq
    ret
  }

  .method public static float64 CToF(float64 c) cil managed
  {
    .maxstack 2
    ldarg.0
    ldc.r8 9.0
    mul
    ldc.r8 5.0
    div
    ldc.r8 32.0
    add
    ret
  }

  .method public static void Main() cil managed
  {
    .entrypoint
    .maxstack 2
    call int32 Syntax42::Answer42()
    call void [mscorlib]System.Console::WriteLine(int32)
    ldc.i4.s 84
    ldc.i4.s 30
    call int32 Syntax42::Gcd(int32, int32)
    call void [mscorlib]System.Console::WriteLine(int32)
    ret
  }
}
