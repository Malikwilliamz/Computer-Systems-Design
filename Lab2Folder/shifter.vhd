LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;


Entity shifter is
	GENERIC(N : INTEGER := 32);
	PORT(
		i_value : IN STD_LOGIC_VECTOR(N-1 downto 0);
		o_value : OUT STD_LOGIC_VECTOR(N-1 downto 0)
	);
	
end;


Architecture rtl of shifter is
	Signal next_value, int_Value, int_result : STD_LOGIC_VECTOR(N-1 downto 0);
	
	Begin
	int_Value <= i_Value;
	adder : Entity work.addALU(rtl)
	GENERIC Map(N =>N)
		PORT MAP(
			i_a => i_Value,
			i_b => int_Value,--4
			i_carry => '0',
			i_addbar => '0',
			o_result => next_value
		);
	adder2 : Entity work.addALU(rtl)
	GENERIC MAP(N =>N)
		PORT MAP(
			i_a => next_value,
			i_b => next_Value,--4
			i_carry => '0',
			i_addbar => '0',
			o_result => int_result
		);
		
	o_Value <= int_result;
		
end rtl;

