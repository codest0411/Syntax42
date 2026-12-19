library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity syntax42 is
    port (
        a_in   : in  integer;
        b_in   : in  integer;
        op_in  : in  character;
        res_out : out integer;
        even_out : out boolean
    );
end entity syntax42;

architecture behavioral of syntax42 is
    constant SCORE : integer := 6 * 7;
    type int_array is array (natural range <>) of integer;

    function fibonacci(n : natural) return integer is
        variable a : integer := 0;
        variable b : integer := 1;
        variable t : integer;
    begin
        if n = 0 then return 0; end if;
        for i in 2 to n loop
            t := a + b; a := b; b := t;
        end loop;
        return b;
    end function;

    function is_prime(n : integer) return boolean is
    begin
        if n < 2 then return false; end if;
        for d in 2 to n - 1 loop
            exit when d * d > n;
            if n mod d = 0 then return false; end if;
        end loop;
        return true;
    end function;

    function factorial(n : natural) return integer is
        variable acc : integer := 1;
    begin
        for i in 2 to n loop acc := acc * i; end loop;
        return acc;
    end function;

    function gcd(x, y : integer) return integer is
        variable a : integer := abs(x);
        variable b : integer := abs(y);
        variable t : integer;
    begin
        while b /= 0 loop t := a mod b; a := b; b := t; end loop;
        return a;
    end function;

    function bin_to_dec(bits : std_logic_vector) return integer is
    begin
        return to_integer(unsigned(bits));
    end function;

    function sort_array(arr : int_array) return int_array is
        variable res : int_array(arr'range) := arr;
        variable tmp : integer;
    begin
        for i in res'low to res'high loop
            for j in i + 1 to res'high loop
                if res(j) < res(i) then
                    tmp := res(i); res(i) := res(j); res(j) := tmp;
                end if;
            end loop;
        end loop;
        return res;
    end function;

    function guess_check(secret, guess : integer) return string is
    begin
        if guess < secret then return "higher";
        elsif guess > secret then return "lower";
        else return "correct";
        end if;
    end function;

    function c_to_f(c : integer) return integer is
    begin
        return (c * 9) / 5 + 32;
    end function;

    function calc(a, b : integer; op : character) return integer is
    begin
        case op is
            when '+' => return a + b;
            when '-' => return a - b;
            when '*' => return a * b;
            when '/' => if b /= 0 then return a / b; else return 0; end if;
            when others => return 0;
        end case;
    end function;
begin
    res_out <= calc(a_in, b_in, op_in) when op_in /= ' ' else SCORE;
    even_out <= (a_in mod 2 = 0);
end architecture behavioral;
