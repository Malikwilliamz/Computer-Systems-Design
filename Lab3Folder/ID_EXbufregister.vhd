LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;

Entity ID_EXbufregister is
    PORT(
        i_clock, i_resetBar, enID_EX : IN STD_LOGIC; -- Added reset, fixed clock type
        RegDst, Jump, Branch, MemRead, MemToReg, Memwrite, ALUsrc, RegWrite : IN STD_LOGIC;
        ALUOp : IN STD_LOGIC_VECTOR(1 downto 0);
        Read1, Read2 : IN STD_LOGIC_VECTOR(7 downto 0);
        Rs, Rt, Rd, writeReg : IN STD_LOGIC_VECTOR(4 downto 0);
        incremented_PC, Signextended : IN STD_LOGIC_VECTOR(31 downto 0);
        
        o_RegDst, o_Jump, o_Branch, o_MemRead, o_MemToReg, o_Memwrite, o_ALUsrc, o_RegWrite : OUT STD_LOGIC;
        o_ALUOp : OUT STD_LOGIC_VECTOR(1 downto 0);
        o_Read1, o_Read2 : OUT STD_LOGIC_VECTOR(7 downto 0);
        o_Rs, o_Rt, o_Rd, o_writeReg : OUT STD_LOGIC_VECTOR(4 downto 0);
        o_incremented_PC, o_Signextended : OUT STD_LOGIC_VECTOR(31 downto 0)
    );
end;

Architecture rtl of ID_EXbufregister is
Begin
    -- 32-bit Registers (PC and Sign Extension)
    signext: entity work.regN generic map(N => 32) port map(i_resetBar, enID_EX, i_clock, Signextended, o_Signextended);
    pc_reg:  entity work.regN generic map(N => 32) port map(i_resetBar, enID_EX, i_clock, incremented_PC, o_incremented_PC);

    -- 8-bit Registers (Read Data)
    r1_reg:  entity work.regN generic map(N => 8) port map(i_resetBar, enID_EX, i_clock, Read1, o_Read1);
    r2_reg:  entity work.regN generic map(N => 8) port map(i_resetBar, enID_EX, i_clock, Read2, o_Read2);

    -- 5-bit Registers (Registers Addresses)
    rs_reg:  entity work.regN generic map(N => 5) port map(i_resetBar, enID_EX, i_clock, Rs, o_Rs);
    rt_reg:  entity work.regN generic map(N => 5) port map(i_resetBar, enID_EX, i_clock, Rt, o_Rt);
    rd_reg:  entity work.regN generic map(N => 5) port map(i_resetBar, enID_EX, i_clock, Rd, o_Rd);
    wr_reg:  entity work.regN generic map(N => 5) port map(i_resetBar, enID_EX, i_clock, writeReg, o_writeReg);

    -- 2-bit Register (ALU Control)
    aluop_reg: entity work.regN generic map(N => 2) port map(i_resetBar, enID_EX, i_clock, ALUOp, o_ALUOp);

    -- 1-bit Registers (Control Signals)
    -- Assuming you have a 1-bit flip-flop or can use regN with N=1
        -- Control Signals using enarDFF_2
    regdst_reg:  enarDFF_2 port map(i_resetBar, RegDst,   enID_EX, i_clock, o_RegDst);
    jump_reg:    enarDFF_2 port map(i_resetBar, Jump,     enID_EX, i_clock, o_Jump);
    branch_reg:  enarDFF_2 port map(i_resetBar, Branch,   enID_EX, i_clock, o_Branch);
    memread_reg: enarDFF_2 port map(i_resetBar, MemRead,  enID_EX, i_clock, o_MemRead);
    memtorg_reg: enarDFF_2 port map(i_resetBar, MemToReg, enID_EX, i_clock, o_MemToReg);
    memwrit_reg: enarDFF_2 port map(i_resetBar, Memwrite, enID_EX, i_clock, o_Memwrite);
    alusrc_reg:  enarDFF_2 port map(i_resetBar, ALUsrc,   enID_EX, i_clock, o_ALUsrc);
    regwrit_reg: enarDFF_2 port map(i_resetBar, RegWrite, enID_EX, i_clock, o_RegWrite);

    
end rtl;
