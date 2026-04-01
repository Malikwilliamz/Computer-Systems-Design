LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;

Entity EX_MEMbufregister is
    PORT(
        i_clock, i_resetbar, enEX_MEM : IN STD_LOGIC;
        RegDst, Jump, Branch, MemRead, MemToReg, Memwrite, ALUsrc, RegWrite : IN STD_LOGIC;
        zeroflag : IN STD_LOGIC;
        addresult : IN STD_LOGIC_VECTOR(31 downto 0);
        ALUresult : IN STD_LOGIC_VECTOR(7 downto 0);
        Read2 : IN STD_LOGIC_VECTOR(7 downto 0);
        selRegister : IN STD_LOGIC_VECTOR(4 downto 0);
        
        o_RegDst, o_Jump, o_Branch, o_MemRead, o_MemToReg, o_Memwrite, o_ALUsrc, o_RegWrite : OUT STD_LOGIC;
        o_zeroflag : OUT STD_LOGIC;
        o_addresult : OUT STD_LOGIC_VECTOR(31 downto 0);
        o_ALUresult : OUT STD_LOGIC_VECTOR(7 downto 0);
        o_Read2 : OUT STD_LOGIC_VECTOR(7 downto 0);
        o_selRegister : OUT STD_LOGIC_VECTOR(4 downto 0)
    );
end;

Architecture rtl of EX_MEMbufregister is
Begin
    -- 32-bit: Branch Address Calculation Result
    addr_reg: entity work.regN generic map(N => 32) 
        port map(i_resetbar, enEX_MEM, i_clock, addresult, o_addresult);

    -- 8-bit: ALU Output and Write Data (Read2)
    alu_reg: entity work.regN generic map(N => 8) 
        port map(i_resetbar, enEX_MEM, i_clock, ALUresult, o_ALUresult);
    r2_reg:  entity work.regN generic map(N => 8) 
        port map(i_resetbar, enEX_MEM, i_clock, Read2, o_Read2);

    -- 5-bit: Destination Register Address
    sel_reg: entity work.regN generic map(N => 5) 
        port map(i_resetbar, enEX_MEM, i_clock, selRegister, o_selRegister);

    -- 1-bit: Control Signals and Zero Flag
    -- (Mapping single bits into the generic regN component)
        -- 1-bit Control Signals using enarDFF_2
    zero_reg:    enarDFF_2 port map(i_resetbar, zeroflag, enEX_MEM, i_clock, o_zeroflag);
    regdst_reg:  enarDFF_2 port map(i_resetbar, RegDst,   enEX_MEM, i_clock, o_RegDst);
    jump_reg:    enarDFF_2 port map(i_resetbar, Jump,     enEX_MEM, i_clock, o_Jump);
    branch_reg:  enarDFF_2 port map(i_resetbar, Branch,   enEX_MEM, i_clock, o_Branch);
    memread_reg: enarDFF_2 port map(i_resetbar, MemRead,  enEX_MEM, i_clock, o_MemRead);
    memtoreg_reg:enarDFF_2 port map(i_resetbar, MemToReg, enEX_MEM, i_clock, o_MemToReg);
    memwrit_reg: enarDFF_2 port map(i_resetbar, Memwrite, enEX_MEM, i_clock, o_Memwrite);
    alusrc_reg:  enarDFF_2 port map(i_resetbar, ALUsrc,   enEX_MEM, i_clock, o_ALUsrc);
    regwrit_reg: enarDFF_2 port map(i_resetbar, RegWrite, enEX_MEM, i_clock, o_RegWrite);


end rtl;
