LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;


Entity control_unit is
	PORT(
		 IR : IN STD_LOGIC_VECTOR(5 downto 0); --IR[31-26]
		 RegDst, Jump, Branch, MemRead, MemToReg, Memwrite, ALUsrc, RegWrite : OUT STD_LOGIC;
		 ALUOp : OUT STD_LOGIC_VECTOR(1 downto 0)
		
		);
end entity;


Architecture rtl of control_unit is
	SIGNAL int_R_format, int_lw, int_sw, int_beq, int_jump : STD_LOGIC;
	
	Begin
	
	int_R_format <= not(IR(5)) and not(IR(4)) and not(IR(3)) and not(IR(2)) and not(IR(1)) and not(IR(0)) ;
	int_lw <= IR(5) and not(IR(4)) and not(IR(3)) and not(IR(2)) and IR(1) and IR(0);
	int_sw <= IR(5) and not(IR(4)) and IR(3) and not(IR(2)) and IR(1) and IR(0);
	int_beq <= not(IR(5)) and not(IR(4)) and not(IR(3)) and IR(2) and not(IR(1)) and not(IR(0));
	int_jump <= not(IR(5)) and not(IR(4)) and not(IR(3)) and not(IR(2)) and IR(1) and not(IR(0));
	
	
	

	RegWrite <= int_R_format or int_lw;
	MemWrite <= int_sw;
	RegDst <= int_R_format;
	Jump <= int_jump;
	MemRead <= int_lw;
	MemtoReg <= int_lw;
	ALUsrc <=  int_lw or int_sw;	
	ALUOp <= int_R_format & int_beq;
	Branch <= int_beq;
	
end rtl;	