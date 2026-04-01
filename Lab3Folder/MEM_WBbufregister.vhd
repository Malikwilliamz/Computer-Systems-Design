LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;

Entity MEM_WBbufregister is
    PORT(
        i_clock, i_resetbar, enMEM_WB : IN STD_LOGIC; -- Added control signals
        RegWrite, MemtoReg : IN STD_LOGIC;
        selRegister : IN STD_LOGIC_VECTOR(4 downto 0);
        ALUresult : IN STD_LOGIC_VECTOR(7 downto 0);
        
        o_RegWrite, o_MemtoReg : OUT STD_LOGIC;
        o_selRegister : OUT STD_LOGIC_VECTOR(4 downto 0);
        o_ALUresult : OUT STD_LOGIC_VECTOR(7 downto 0)
    );
end;

Architecture rtl of MEM_WBbufregister is
	Begin
		 -- 8-bit: ALU Result (Data to be written back or used as address)
		 alu_reg: entity work.regN generic map(N => 8) 
			  port map(i_resetbar, enMEM_WB, i_clock, ALUresult, o_ALUresult);

		 -- 5-bit: Destination Register Address
		 sel_reg: entity work.regN generic map(N => 5) 
			  port map(i_resetbar, enMEM_WB, i_clock, selRegister, o_selRegister);

		 -- 1-bit: Final Write-Back Control Signals
		 regw_reg: enarDFF_2 port map(i_resetBar, RegWrite, enMEM_WB, i_clock, o_RegWrite);

	    m2r_reg: enarDFF_2 port map(i_resetBar, MemtoReg, enMEM_WB, i_clock, o_MemtoReg);

end rtl;
