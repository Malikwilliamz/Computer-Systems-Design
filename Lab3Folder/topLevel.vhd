LIBRARY ieee;
LIBRARY lpm;
USE lpm.lpm_components.all;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;
use ieee.std_logic_misc.all;


Entity topLevel is
	PORT(
		ValueSelect : IN STD_LOGIC_VECTOR(2 downto 0);
		GClock   : IN STD_LOGIC;
		datamemclock : IN STD_LOGIC;
		GReset  : IN STD_LOGIC;
		
		MuxOut : OUT STD_LOGIC_VECTOR(7 downto 0);
		datawritten : OUT STD_LOGIC_VECTOR(7 downto 0);
		Instruction : OUT STD_LOGIC_VECTOR(31 downto 0);
		
		BranchOut : OUT STD_LOGIC;
		ZeroOut   : OUT STD_LOGIC;
		MemWriteOut  : OUT STD_LOGIC;
		RegWriteOut : OUT STD_LOGIC;
		
		--Debugging---
		Memreadout : OUT STD_LOGIC;
		MemtoRegout : OUT STD_LOGIC;
		ALUsrcout : OUT STD_LOGIC;
		ALUOpout : OUT STD_LOGIC_vector(1 downto 0);
		ALUopselout : OUT STD_LOGIC_VECTOR(2 downto 0);

		---debug---
		data_to_mem: OUT STD_LOGIC_VECTOR(7 downto 0);
		mem: OUT STD_LOGIC_VECTOR(7 downto 0)
		
		);
		
		
end entity;



Architecture rtl of topLevel is
	---Control Signals---------
	Signal int_IR : STD_LOGIC_VECTOR(5 downto 0);
	Signal int_RegDst, int_Jump, int_Branch, int_MemRead, int_MemToReg, int_Memwrite, int_ALUsrc, int_RegWrite : STD_LOGIC;
	Signal int_ALUOp : STD_LOGIC_VECTOR(1 downto 0);
	
	---PC signals-----------
	Signal int_PCin : STD_LOGIC_VECTOR(31 downto 0);
	Signal int_PCout : STD_LOGIC_VECTOR(31 downto 0);
	
	---PC ALU1----------
	Signal int_a, int_b, int_result  : STD_LOGIC_VECTOR(31 downto 0);
	Signal int_extendPCplus4   : STD_LOGIC_VECTOR(31 downto 0);
	
   ---PC ALU2----------
	Signal int_a2, int_b2, int_result2  : STD_LOGIC_VECTOR(31 downto 0);
	
	---Main ALU2----------
	Signal int_a3, int_b3, int_result3  : STD_LOGIC_VECTOR(7 downto 0);
	
	---Operations ALU-----
	Signal int_ALUopsel: STD_LOGIC_VECTOR(2 downto 0);
	Signal int_zeroflag : STD_LOGIC;
	Signal int_addressextended2, int_writeALU : STD_LOGIC_VECTOR(7 downto 0);
	Signal int_addressextended, int_addressextendedbranch: STD_LOGIC_VECTOR(31 downto 0);
	
	---Register File Signals-----
	Signal int_readreg1, int_readreg2, int_writereg : STD_LOGIC_VECTOR(4 downto 0);
	Signal int_writeData : STD_LOGIC_VECTOR(7 downto 0);

	SIgnal int_readData1 : STD_LOGIC_VECTOR(7 downto 0);
	SIgnal int_readData2 : STD_LOGIC_VECTOR(7 downto 0);
	
	---Data Memory-----
	Signal int_address, int_memout, int_datawrite : STD_LOGIC_VECTOR(7 downto 0);
	Signal int_writeen : STD_LOGIC;
	Signal int_memzero : STD_LOGIC_VECTOR(23 downto 0);
	Signal int_memxtend : STD_LOGIC_VECTOR(31 downto 0);
	
	---Instruction Memory-----
	Signal int_instructionAddress: STD_LOGIC_VECTOR(7 downto 0);
	Signal int_instruction : STD_LOGIC_VECTOR(31 downto 0);
	signal int_chopped : STD_LOGIC_VECTOR(25 downto 0);
	signal int_choppedextended : STD_LOGIC_VECTOR(31 downto 0);
	signal int_choppedshifted :  STD_LOGIC_VECTOR(27 downto 0);
	
	---ALU control unit-------
	Signal int_ALUselout : STD_LOGIC_VECTOR(2 downto 0); 
	
	----PC muxes----
	Signal int_pc1muxout : STD_LOGIC_VECTOR(31 downto 0);
	
	---Branch signals----
	Signal int_zero, int_extender : STD_LOGIC_VECTOR(15 downto 0);
	


	Begin
	
	---IF STAGE-------------------------------------------------------------------------------
	
		--PC muxs----
	pcmux1 : Entity work.mux21SingleCycleProc(rtl)
		PORT MAP(
		   i_A => int_result,
			i_B => int_result2, 
			i_Sel => int_branch and int_zeroflag,
			o => int_PCin
		);
	
	---PC ALU1---------
	PCALU1 : Entity work.addALU(rtl)
		--GENERIC MAP(N => 8)
		PORT MAP(
			i_a => int_PCout,
			i_b => int_b,--4
			i_carry => '0',
			i_addbar => '0',
			o_result => int_result
		);
		
		---PC----
	PC : Entity work.PC(rtl)
		PORT MAP(
			PCin => int_PCin,
			clock => datamemclock,
			i_resetbar => GReset,
			PCout => int_PCout
		);
		---Instruction Mem----
	instructions : Entity work.Instructionrom(rtl)
		PORT MAP(
			address => int_PCout(7 downto 0),
			inclock => Gclock,
			q => int_instruction
			
		);
	---IF_ID STAGE----------------------------------------------------------------
	
	
	
	---ID STAGE------------------------------------------------------------------
	---addALU---------
	addALU : Entity work.addALU(rtl)
		PORT MAP(
			i_a => int_result,
			i_b => int_addressextendedbranch, 
			i_carry => '0',
			i_addbar => '0',
			o_result => int_result2
		);
	
	---Control Unit-----
	controller : Entity work.control_unit(rtl)
		PORT MAP(
			IR => int_IR,
			RegDst => int_RegDst,
			Jump => int_Jump,
			Branch => int_Branch,
			MemRead => int_MemRead,
			MemToReg => int_MemToReg,
			MemWrite => int_Memwrite,
			ALUsrc => int_ALUsrc,
			RegWrite => int_RegWrite,
			ALUop => int_ALUop
		);
		
	---Register File-----
	regFile : Entity work.registerFile(rtl)
		PORT MAP(
			i_resetbar => GReset,
			i_clk => Gclock,
			readRegister1 => int_instruction(25 downto 21),
			readRegister2 => int_instruction(20 downto 16),
			writeRegister => int_writereg,
			writeData => int_writeData,
			regWrite => int_RegWrite,

			readData1 => int_readData1,
			readData2 => int_readData2 
			);
	---Checking equivalence-----
	int_regEqual => int_readData1 xnor int_readData2;
	---ID_EX STAGE------------------------------------------------------------------
	---EX STAGE---------------------------------------------------------------------
		
	---Operations ALU-----
	ALUmuxin2 : Entity work.mux21SingleCycleProc(rtl)--STUCK HERE TRYING TO FIGURE OUT WHY WE SIGN EXTENDING IR[15..0]
		GENERIC MAP(G_width => 8)
		PORT MAP(
			i_A => int_readdata2,
			i_B => int_instruction(7 downto 0),
			i_Sel => int_ALUsrc,
			o => int_writeALU
		);
	ALU : Entity work.ALU(rtl)
		PORT MAP(
		   i_a => int_readData1,
			i_b => int_writeALU, 
			i_operation => int_ALUselout,
			o_result => int_result3,
			zeroflag => int_zeroflag
		);
		
	---ALU control unit----
	ALUcont : Entity work.ALUcontrol(rtl)
		PORT MAP(
			ALUop => int_ALUop,
			funct => int_instruction(5 downto 0),
			operation => int_ALUselout
		);
		
		
	mux : Entity work.mux21SingleCycleProc(rtl)
		GENERIC MAP(G_width => 5)
		PORT MAP(
			i_A => int_instruction(20 downto 16),
			i_B => int_instruction(15 downto 11), ---rd register
			i_Sel => int_regdst,
			o => int_writereg
		);
	---EX_MEM STAGE-----------------------------------------------------------------------

	---MEM STAGE---------------------------------------------------------------------------
	-----RAM memory--------
		datamemOG : Entity work.Memoryram(rtl)
		PORT MAP(
			address => int_result3,
			i_data_to_write => int_readData2,
			i_write_enable => int_Memwrite,
			inclock => datamemclock,
			q => int_memout
		);
		
		
	---MEM_WB STAGE-----------------------------------------------------------------------
	
	
	---WB STAGE----------------------------------------------------------------------------
	writemux : Entity work.mux21SingleCycleProc(rtl)
		GENERIC MAP(G_width => 8)
		PORT MAP(
			i_A => int_result3,
			i_B => int_memout, 
			i_Sel => int_MemToReg,
			o => int_writeData
		);




	
	-- Converts the integer 4 into an 8-bit binary vector ("000...0100")
	int_b <= std_logic_vector(to_unsigned(4, 32)); ---4 for incrementing the PC
	
	---Assigning signals----
	int_IR <= int_instruction(31 downto 26);
	int_readreg1 <= int_instruction(25 downto 21);
	int_readreg2 <= int_instruction(20 downto 16);

	--for Jump instruction----
	int_choppedshifted <= int_instruction(25 downto 0) & "00";
	int_choppedextended <= int_result(31 downto 28) & int_choppedshifted;
	
	
	
	--For Branch instruction-----
	int_addressextended <= (31 downto 16 =>  int_instruction(15)) & int_instruction(15 downto 0);
	shifty : Entity work.shifter(rtl)
		PORT MAP(
			i_value =>int_addressextended,
			o_value =>int_addressextendedbranch
		);
		
	int_addressextended2<= int_instruction(15) & int_instruction(6 downto 0);  --goes into ALU mux

	
	--Data memory signals------
	int_memzero <= "000000000000000000000000";
	
	--Control Signals-------
	Instruction <= int_instruction;
	BranchOut <= int_branch;
	ZeroOut  <= int_zeroflag;
	MemWriteOut <= int_memwrite;
	RegWriteOut <= int_regWrite;
	datawritten <= int_writeData;
	mem <= int_memout;
	ALuOpout <= int_ALUop;
	ALUsrcout <= int_ALUsrc;
	Memreadout <= int_memRead;
	MemtoRegout <= int_memToReg;
	ALUopselout <= int_ALUselout;
	data_to_mem <= int_readData2;
	
	
	--Output mux----
	mux_out : Entity work.mux81SingleCycleProc(rtl)
		PORT MAP(
			i_A => int_PCout(7 downto 0),
			i_B => int_result3,
			i_C => int_readData1,
			i_D => int_ReadData2,
			i_E => int_writeData,
			i_F => "00000"&int_ALUselout,
			i_G => "0000000"&int_regDst,
			i_H => "0000000"&int_regWrite,
			
			i_s0 => ValueSelect(0),
			i_s1 => ValueSelect(1),
			i_s2 => ValueSelect(2),
			
			o => MuxOut
		);
	


	--signextended <= int_addressextendedbranch;
	--alu2out <= int_result2;
	--alu1out <= int_result;
	--jumpaddress <= int_choppedextended;
	--mux1out <= int_pc1muxout;
	--pcin <= int_PCin;
	--int_extendPCplus4 <= "000000000000000000000000" & int_result;
	--int_a2 <= int_extendPCplus4;
	
	
		---Data Memory---------
	--datamem : Entity work.memRam(rtl)
	--	PORT MAP(
	--		address => int_result3,
	--		i_resetbar => GReset,
	--		i_data_to_write => int_readData2,
	--		i_write_enable => int_Memwrite,
	--		i_read_enable => int_MemRead,
	--		inclock => GClock,
	--		q => int_memout
	--	);
		

		

	
	--pcmux2 : Entity work.mux21SingleCycleProc(rtl)
		--GENERIC MAP(G_WIDTH => 8)
	--	PORT MAP(
	--		i_A => int_pc1muxout,
	--		i_B => int_choppedextended, 
	--		i_Sel => int_Jump,
	--		o => int_PCin
	--	);
	
	
	
	
	

	
	
	
end rtl;