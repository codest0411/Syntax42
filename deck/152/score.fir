FIRRTL version 2.0.0
circuit Syntax42 :
  module Syntax42 :
    input clock : Clock
    input reset : UInt<1>
    input a : UInt<16>
    input b : UInt<16>
    input op : UInt<2>
    input secret : UInt<16>
    input tempC : SInt<16>
    output answer : UInt<16>
    output fibOut : UInt<16>
    output isEven : UInt<1>
    output minOut : UInt<16>
    output maxOut : UInt<16>
    output tempF : SInt<16>
    output guessHint : UInt<2>
    output calcOut : UInt<16>
    output gcdStep : UInt<16>

    node six = UInt<8>(6)
    node seven = UInt<8>(7)
    answer <= mul(six, seven)

    reg fibA : UInt<16>, clock with :
      reset => (reset, UInt<16>(0))
    reg fibB : UInt<16>, clock with :
      reset => (reset, UInt<16>(1))
    fibA <= fibB
    fibB <= bits(add(fibA, fibB), 15, 0)
    fibOut <= fibA

    isEven <= eq(bits(a, 0, 0), UInt<1>(0))

    minOut <= mux(lt(a, b), a, b)
    maxOut <= mux(gt(a, b), a, b)

    node scaled = mul(tempC, SInt<16>(9))
    tempF <= add(div(scaled, SInt<16>(5)), SInt<16>(32))

    when eq(a, secret) :
      guessHint <= UInt<2>(0)
    else :
      when lt(a, secret) :
        guessHint <= UInt<2>(1)
      else :
        guessHint <= UInt<2>(2)

    node sum = bits(add(a, b), 15, 0)
    node diff = bits(sub(a, b), 15, 0)
    node prod = bits(mul(a, b), 15, 0)
    node quot = mux(eq(b, UInt<16>(0)), UInt<16>(0), div(a, b))
    calcOut <= mux(eq(op, UInt<2>(0)), sum, mux(eq(op, UInt<2>(1)), diff, mux(eq(op, UInt<2>(2)), prod, quot)))

    reg gx : UInt<16>, clock with :
      reset => (reset, UInt<16>(42))
    reg gy : UInt<16>, clock with :
      reset => (reset, UInt<16>(18))
    when neq(gy, UInt<16>(0)) :
      gx <= gy
      gy <= rem(gx, gy)
    gcdStep <= gx
