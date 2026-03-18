LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;


Entity ALUcontrol is
	PORT(
		 ALUop: IN STD_LOGIC_VECTOR(1 downto 0); --IR[31-26]
		 funct : IN STD_LOGIC_VECTOR(5 downto 0);
		 operation : OUT STD_LOGIC_VECTOR(2 downto 0)
		
		);
end entity;


Architecture rtl of ALUcontrol is
	
	Begin
	
	operation(0) <= ALUop(1) and (funct(3) or funct(0));
	operation(1) <= not(funct(2)) or  not(ALUop(1));
	operation(2) <= ALUop(0) or (ALUop(1) and funct(1));
	
	
end rtl;