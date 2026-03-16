LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;


Entity halfadder is
	PORT(i_a : IN std_logic;
		  i_b : IN std_logic;
		  o_carry : OUT std_logic;
		  o_result : OUT std_logic
	);
	
end halfadder;

Architecture rtl of halfadder is
	SIGNAL int_carry, int_result : std_logic;
	
	Begin
		int_carry <= i_a and i_b;
		int_result <= i_a xor i_b;
		
		o_carry <= int_carry;
		o_result <= int_result;
	
end rtl;