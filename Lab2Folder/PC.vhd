LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;


Entity PC is
	PORT(
		PCin : IN STD_logic_vector(31 downto 0);
		clock : IN STD_LOGIC;
		i_resetbar : IN STD_LOGIC;
		PCout : OUT STD_logic_vector(31 downto 0)
	);
	
end;


Architecture rtl of PC is

	Begin
		---Acquire new PC and we 
		PCreg : Entity work.reg32(rtl)
			GENERIC MAP(N=>32)
			PORT MAP(
				i_resetbar => i_resetbar,
				i_enable => '1',
				i_clock => clock,
				i_Value => PCin,
				o_Value => PCout
			);
end rtl;
	