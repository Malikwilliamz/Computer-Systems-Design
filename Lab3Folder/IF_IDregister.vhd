LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;

Entity IF_IDbufregister is

	PORT(
		IR : IN STD_LOGIC_VECTOR(31 downto 0); --IR[31-26]
		nextPC : IN STD_LOGIC_VECTOR(31 downto 0);
		i_clock : IN STD_LOGIC;
		i_resetBar : IN STD_LOGIC;
		flush : IN STD_LOGIC; --From the hazard detection units
		IF_IDwrite : IN STD_LOGIC;
		
		nextPCout : OUT STD_LOGIC_VECTOR(31 downto 0);
		currentIR : OUT STD_LOGIC_VECTOR(31 downto 0)
	);
	
	
end;


Architecture rtl of IF_IDbufregister is

	Begin
	-----Instruciton register-------
	instructions : Entity work.reg32(rtl)
		Generic Map(N => 32)
		Port Map(
		  i_resetBar => i_resetBar and not(flush), 
        i_enable   => IF_IDwrite, 
        i_clock    => i_clock, 
        i_Value    => IR, 
        o_Value    => currentIR
		);
		
	---PC register-----
	regist : Entity work.reg32(rtl)
		Generic Map(N => 32)
		Port Map(
		  i_resetBar => i_resetBar and not(flush), 
        i_enable   => IF_IDwrite, 
        i_clock    => i_clock, 
        i_Value    => nextPC, 
        o_Value    => nextPCout
		);
		

end rtl;

	