#version 3.7;
global_settings { assumed_gamma 1.0 }

camera { location <0, 4, -14> look_at <0, 2, 0> }
light_source { <10, 15, -10> color rgb <1, 1, 1> }

#declare Score = 6 * 7;

#macro Fib(N)
  #local A = 0; #local B = 1; #local I = 0;
  #while (I < N) #local T = A + B; #local A = B; #local B = T; #local I = I + 1; #end
  A
#end

#macro IsPrime(N)
  #local Res = (N >= 2 ? 1 : 0); #local D = 2;
  #while (D * D <= N & Res = 1)
    #if (mod(N, D) = 0) #local Res = 0; #end
    #local D = D + 1;
  #end
  Res
#end

#macro Factorial(N)
  #local R = 1; #local I = 2;
  #while (I <= N) #local R = R * I; #local I = I + 1; #end
  R
#end

#macro Gcd(A, B)
  #local X = A; #local Y = B;
  #while (Y != 0) #local T = mod(X, Y); #local X = Y; #local Y = T; #end
  X
#end

#macro CtoF(C) (C * 9 / 5 + 32) #end
#macro IsEven(N) (mod(N, 2) = 0) #end

#declare Nums = array[5] { 9, 2, 7, 4, 1 }
#declare Lo = Nums[0]; #declare Hi = Nums[0];
#local K = 0;
#while (K < 5)
  #if (Nums[K] < Lo) #declare Lo = Nums[K]; #end
  #if (Nums[K] > Hi) #declare Hi = Nums[K]; #end
  box { <K - 2.4, 0, 0>, <K - 1.7, Nums[K] * 0.4, 0.7>
    pigment { color rgb <(IsPrime(Nums[K]) ? 1 : 0.2), 0.7, (IsEven(Nums[K]) ? 1 : 0.3)> }
  }
  #local K = K + 1;
#end

text { ttf "timrom.ttf" concat("42 | fib=", str(Fib(8),0,0), " gcd=", str(Gcd(48,18),0,0)) 0.2, 0
  scale 0.8 translate <-3.5, 4.2, 0> pigment { color rgb <1, 0.85, 0.2> }
}
sphere { <0, CtoF(0) * 0.05, 2>, Factorial(3) * 0.1 pigment { color rgb <0.2, 0.8, 1> } }
