with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Characters.Handling; use Ada.Characters.Handling;

procedure Score is
   type Int_Array is array (Positive range <>) of Integer;

   function Answer42 return Integer is (6 * 7);

   function Fibonacci (N : Natural) return Integer is
      A : Integer := 0;
      B : Integer := 1;
      Tmp : Integer;
   begin
      for I in 1 .. N loop
         Tmp := A + B; A := B; B := Tmp;
      end loop;
      return A;
   end Fibonacci;

   function Is_Prime (N : Integer) return Boolean is
      D : Integer := 2;
   begin
      if N < 2 then return False; end if;
      while D * D <= N loop
         if N mod D = 0 then return False; end if;
         D := D + 1;
      end loop;
      return True;
   end Is_Prime;

   function Reverse_Str (S : String) return String is
      Out_S : String (1 .. S'Length);
      Idx : Positive := 1;
   begin
      for I in reverse S'Range loop
         Out_S (Idx) := S (I);
         Idx := Idx + 1;
      end loop;
      return Out_S;
   end Reverse_Str;

   function Is_Palindrome (S : String) return Boolean is
      Low : constant String := To_Lower (S);
   begin
      return Low = Reverse_Str (Low);
   end Is_Palindrome;

   function Factorial (N : Natural) return Long_Integer is
      Acc : Long_Integer := 1;
   begin
      for I in 2 .. N loop
         Acc := Acc * Long_Integer (I);
      end loop;
      return Acc;
   end Factorial;

   function Bin_To_Dec (Bits : String) return Integer is
      Val : Integer := 0;
   begin
      for C of Bits loop
         Val := Val * 2 + (if C = '1' then 1 else 0);
      end loop;
      return Val;
   end Bin_To_Dec;

   procedure Sort_Array (Arr : in out Int_Array) is
      Tmp : Integer;
   begin
      for I in Arr'First .. Arr'Last - 1 loop
         for J in Arr'First .. Arr'Last - (I - Arr'First) - 1 loop
            if Arr (J) > Arr (J + 1) then
               Tmp := Arr (J); Arr (J) := Arr (J + 1); Arr (J + 1) := Tmp;
            end if;
         end loop;
      end loop;
   end Sort_Array;

   function Gcd (X, Y : Integer) return Integer is
      A : Integer := X; B : Integer := Y; T : Integer;
   begin
      while B /= 0 loop
         T := A mod B; A := B; B := T;
      end loop;
      return A;
   end Gcd;

   function Guess_Check (Guess, Target : Integer) return String is
   begin
      if Guess < Target then return "higher";
      elsif Guess > Target then return "lower";
      else return "correct";
      end if;
   end Guess_Check;

   procedure Min_Max (Arr : Int_Array; Lo, Hi : out Integer) is
   begin
      Lo := Arr (Arr'First); Hi := Lo;
      for V of Arr loop
         if V < Lo then Lo := V; end if;
         if V > Hi then Hi := V; end if;
      end loop;
   end Min_Max;

   function Char_Count (S : String; Target : Character) return Natural is
      Count : Natural := 0;
   begin
      for C of S loop
         if C = Target then Count := Count + 1; end if;
      end loop;
      return Count;
   end Char_Count;

   function C_To_F (C : Float) return Float is ((C * 9.0 / 5.0) + 32.0);
   function Even_Or_Odd (N : Integer) return String is (if N mod 2 = 0 then "even" else "odd");

   function Calc (A, B : Float; Op : Character) return Float is
   begin
      case Op is
         when '+' => return A + B;
         when '-' => return A - B;
         when '*' => return A * B;
         when '/' => return A / B;
         when others => return 0.0;
      end case;
   end Calc;

   Nums : Int_Array := (42, 7, 19, 3, 25);
   Lo, Hi : Integer;
begin
   Sort_Array (Nums);
   Min_Max (Nums, Lo, Hi);
   Put_Line ("42=" & Integer'Image (Answer42) & " Fib(8)=" & Integer'Image (Fibonacci (8)));
   Put_Line ("Prime(17)=" & Boolean'Image (Is_Prime (17)) & " Pal=" & Boolean'Image (Is_Palindrome ("Racecar")));
   Put_Line ("Fact(6)=" & Long_Integer'Image (Factorial (6)) & " Bin=" & Integer'Image (Bin_To_Dec ("101010")));
   Put_Line ("GCD=" & Integer'Image (Gcd (42, 30)) & " Guess=" & Guess_Check (30, 42));
   Put_Line ("Min=" & Integer'Image (Lo) & " Max=" & Integer'Image (Hi) & " Parity=" & Even_Or_Odd (42));
end Score;
