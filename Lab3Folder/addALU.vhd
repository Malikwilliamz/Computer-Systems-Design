LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;
use ieee.std_logic_misc.all;

ENTITY addALU IS
    GENERIC(N : INTEGER := 32);
    PORT(
        i_a      : IN  std_logic_vector(N-1 downto 0);
        i_b      : IN  std_logic_vector(N-1 downto 0);
        i_carry  : IN  std_logic;          -- external carry-in
        i_addbar : IN  std_logic;          -- 0 = add, 1 = subtract
        o_carry  : OUT std_logic;          -- final carry-out
        o_result : OUT std_logic_vector(N-1 downto 0);
		  zeroflag : OUT std_logic
    );
END addALU;

ARCHITECTURE rtl OF addALU IS

    SIGNAL int_b1,int_b        : std_logic_vector(N-1 downto 0);
    SIGNAL int_result   : std_logic_vector(N-1 downto 0);
    SIGNAL int_carryout : std_logic_vector(N downto 0);
	 Signal notzero : std_logic;



BEGIN

    --------------------------------------------------------------------
    -- XOR B with addbar to support subtraction (B ⊕ 1 = NOT B)
    --------------------------------------------------------------------
	 notzero <= not(nor_reduce(i_a) and nor_reduce(i_b));
    int_b1 <= i_b XOR (i_b'range => i_addbar);
	 int_b <= std_logic_vector(unsigned(int_b1) + 1) when (i_addbar ='1' and notzero='1') else i_b;

    --------------------------------------------------------------------
    -- Initial carry-in (LSB)
    --------------------------------------------------------------------
    int_carryout(0) <= i_carry;

    --------------------------------------------------------------------
    -- Generate N full adders
    --------------------------------------------------------------------
    gen_adders : FOR i IN 0 TO N-1 GENERATE
        fa : fulladder
            PORT MAP(
                i_a      => i_a(i),
                i_b      => int_b(i),
                i_addbar => '0',
                i_carry  => int_carryout(i),
                o_carry  => int_carryout(i+1),
                o_result => int_result(i)
            );
    END GENERATE;

    --------------------------------------------------------------------
    -- Outputs
    --------------------------------------------------------------------
    o_result <= int_result;
    o_carry  <= int_carryout(N);
	 zeroflag <= nor_reduce(int_result);
END rtl;