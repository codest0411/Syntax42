DefinitionBlock ("syntax42.aml", "SSDT", 2, "SYN42 ", "SCORE42 ", 0x00000001)
{
    Scope (\_SB)
    {
        Device (S42D)
        {
            Name (_HID, "SYN4200")
            Name (ARR0, Package (5) { 42, 7, 19, 3, 25 })

            Method (ANSW, 0, NotSerialized)
            {
                Multiply (6, 7, Local0)
                Return (Local0)
            }

            Method (FIBO, 1, NotSerialized)
            {
                Store (0, Local0)
                Store (1, Local1)
                Store (0, Local2)
                While (LLess (Local2, Arg0))
                {
                    Add (Local0, Local1, Local3)
                    Store (Local1, Local0)
                    Store (Local3, Local1)
                    Increment (Local2)
                }
                Return (Local0)
            }

            Method (PRIM, 1, NotSerialized)
            {
                If (LLess (Arg0, 2)) { Return (0) }
                Store (2, Local0)
                While (LLessEqual (Multiply (Local0, Local0), Arg0))
                {
                    Mod (Arg0, Local0, Local1)
                    If (LEqual (Local1, 0)) { Return (0) }
                    Increment (Local0)
                }
                Return (1)
            }

            Method (FACT, 1, NotSerialized)
            {
                Store (1, Local0)
                Store (2, Local1)
                While (LLessEqual (Local1, Arg0))
                {
                    Multiply (Local0, Local1, Local0)
                    Increment (Local1)
                }
                Return (Local0)
            }

            Method (GCD, 2, NotSerialized)
            {
                Store (Arg0, Local0)
                Store (Arg1, Local1)
                While (LNotEqual (Local1, 0))
                {
                    Mod (Local0, Local1, Local2)
                    Store (Local1, Local0)
                    Store (Local2, Local1)
                }
                Return (Local0)
            }

            Method (GUES, 2, NotSerialized)
            {
                If (LLess (Arg0, Arg1)) { Return ("higher") }
                If (LGreater (Arg0, Arg1)) { Return ("lower") }
                Return ("correct")
            }

            Method (CTOF, 1, NotSerialized)
            {
                Divide (Multiply (Arg0, 9), 5, Local0, Local1)
                Return (Add (Local1, 32))
            }

            Method (EVEN, 1, NotSerialized)
            {
                Mod (Arg0, 2, Local0)
                If (LEqual (Local0, 0)) { Return ("even") }
                Return ("odd")
            }

            Method (CALC, 3, NotSerialized)
            {
                If (LEqual (Arg2, 0)) { Return (Add (Arg0, Arg1)) }
                If (LEqual (Arg2, 1)) { Return (Subtract (Arg0, Arg1)) }
                If (LEqual (Arg2, 2)) { Return (Multiply (Arg0, Arg1)) }
                If (LAnd (LEqual (Arg2, 3), LNotEqual (Arg1, 0)))
                {
                    Divide (Arg0, Arg1, Local0, Local1)
                    Return (Local1)
                }
                Return (0)
            }
        }
    }
}
