LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE work.CEG3155_essentials_pkg.all;
USE ieee.numeric_std.ALL;


Entity fulladder is
	PORT(i_a : IN std_logic;
		  i_b : IN std_logic;
		  i_addbar : IN std_logic;
		  i_carry : IN std_logic;
		  o_carry : OUT std_logic;
		  o_result : OUT std_logic
	);
	
end fulladder;

Architecture rtl of fulladder is
	SIGNAL int_carry, int_result, int_b, int_sum1, int_carry1, int_carry2 : std_logic;
	
	COMPONENT halfadder
		PORT(i_a : IN std_logic;
			  i_b : IN std_logic;
			  o_carry : OUT std_logic;
			  o_result : OUT std_logic
		);
	END COMPONENT;
	
	Begin
		ha1 : halfadder
			PORT MAP (i_a => i_a,
						 i_b => i_b,
						 o_carry => int_carry1,
						 o_result => int_sum1
			);
		
		ha2 : halfadder
			PORT MAP (i_a => i_carry,
						 i_b => int_sum1,
						 o_carry => int_carry2,
						 o_result => int_result
			);
		
		
		
	int_b <= i_b xor i_addbar; --Complements the b based on whether i_add is high or low
	  int_carry <= int_carry2 or int_carry1;
		
		--Final outputs
		o_result <= int_result;
		o_carry <= int_carry;
		
		
		
	
end rtl;