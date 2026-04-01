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



Architecture rtl of registerFile is
    type regArray is array(0 to 31) of std_logic_vector(7 downto 0); -- Full MIPS range
    signal registers : regArray := (others => (others => '0'));
Begin

    -- 1. ASYNCHRONOUS READS (Combinational)
    -- MIPS requirement: Data must be available immediately for the ALU
    readData1 <= registers(to_integer(unsigned(readRegister1)));
    readData2 <= registers(to_integer(unsigned(readRegister2)));

    -- 2. SYNCHRONOUS WRITE (Clocked)
    process(i_clk)
    begin
        if rising_edge(i_clk) then
            if i_resetbar = '0' then
                registers <= (others => (others => '0'));
            elsif regWrite = '1' then
                -- Standard MIPS: prevent writing to Register 0 if you want $zero to stay 0
                if writeRegister /= "00000" then 
                    registers(to_integer(unsigned(writeRegister))) <= writeData;
                end if;
            end if;
        end if;
    end process;

    -- Monitoring output
    outwritten <= registers(to_integer(unsigned(writeRegister)));

end rtl;

Architecture rtl2 of RegisterFile is
	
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
	
	
	
end rtl2;