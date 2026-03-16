LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;

Entity registerFile is
	PORT(
		i_resetbar : IN STD_LOGIC;
		i_clk : IN STD_LOGIC;
		readRegister1 : IN STD_logic_vector(4 downto 0);
		readRegister2 : IN STD_logic_vector(4 downto 0);
		writeRegister : IN STD_logic_vector(4 downto 0);
		writeData : IN STD_logic_vector(7 downto 0);
		regWrite  : IN STD_LOGIC;
		
		outwritten : OUT STD_logic_vector(7 downto 0);
		
		readData1 : OUT  STD_logic_vector(7 downto 0);
		readData2 : OUT  STD_logic_vector(7 downto 0)
		);
		
end;



Architecture rtl of RegisterFile is
	
	type regArray is array(0 to 7) of std_logic_vector(7 downto 0);
	signal registers : regArray;
	signal int_writedata : STD_logic_vector(7 downto 0);
	
	
	
	Begin
	
		
		readData1 <= registers(to_integer(unsigned(readRegister1)));
		readData2 <= registers(to_integer(unsigned(readRegister2)));
		
			
		dff : Entity work.reg32(rtl) 
			PORT MAP(
				i_resetbar => i_resetbar,
				i_Value 	=> writeData,
				i_enable => regWrite,
				i_clock	=> i_clk,
				o_Value		=> int_writedata
			);
		
		registers(to_integer(unsigned(writeRegister))) <= int_writedata;
		outwritten <= registers(to_integer(unsigned(writeRegister)));
	
	
	
end rtl;