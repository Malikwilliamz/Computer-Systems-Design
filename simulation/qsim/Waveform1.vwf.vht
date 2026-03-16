-- Copyright (C) 2025  Altera Corporation. All rights reserved.
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, the Altera Quartus Prime License Agreement,
-- the Altera IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Altera and sold by Altera or its authorized distributors.  Please
-- refer to the Altera Software License Subscription Agreements 
-- on the Quartus Prime software download page.

-- *****************************************************************************
-- This file contains a Vhdl test bench with test vectors .The test vectors     
-- are exported from a vector file in the Quartus Waveform Editor and apply to  
-- the top level entity of the current Quartus project .The user can use this   
-- testbench to simulate his design using a third-party simulation tool .       
-- *****************************************************************************
-- Generated on "03/15/2026 15:05:17"
                                                             
-- Vhdl Test Bench(with test vectors) for design  :          topLevel
-- 
-- Simulation tool : 3rd Party
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY topLevel_vhd_vec_tst IS
END topLevel_vhd_vec_tst;
ARCHITECTURE topLevel_arch OF topLevel_vhd_vec_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL ALUOpout : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL ALUsrcout : STD_LOGIC;
SIGNAL BranchOut : STD_LOGIC;
SIGNAL datawritten : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL GClock : STD_LOGIC;
SIGNAL GReset : STD_LOGIC;
SIGNAL Instruction : STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL Memreadout : STD_LOGIC;
SIGNAL MemtoRegout : STD_LOGIC;
SIGNAL MemWriteOut : STD_LOGIC;
SIGNAL MuxOut : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL RegWriteOut : STD_LOGIC;
SIGNAL ValueSelect : STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL ZeroOut : STD_LOGIC;
COMPONENT topLevel
	PORT (
	ALUOpout : BUFFER STD_LOGIC_VECTOR(1 DOWNTO 0);
	ALUsrcout : BUFFER STD_LOGIC;
	BranchOut : BUFFER STD_LOGIC;
	datawritten : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	GClock : IN STD_LOGIC;
	GReset : IN STD_LOGIC;
	Instruction : BUFFER STD_LOGIC_VECTOR(31 DOWNTO 0);
	Memreadout : BUFFER STD_LOGIC;
	MemtoRegout : BUFFER STD_LOGIC;
	MemWriteOut : BUFFER STD_LOGIC;
	MuxOut : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	RegWriteOut : BUFFER STD_LOGIC;
	ValueSelect : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
	ZeroOut : BUFFER STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : topLevel
	PORT MAP (
-- list connections between master ports and signals
	ALUOpout => ALUOpout,
	ALUsrcout => ALUsrcout,
	BranchOut => BranchOut,
	datawritten => datawritten,
	GClock => GClock,
	GReset => GReset,
	Instruction => Instruction,
	Memreadout => Memreadout,
	MemtoRegout => MemtoRegout,
	MemWriteOut => MemWriteOut,
	MuxOut => MuxOut,
	RegWriteOut => RegWriteOut,
	ValueSelect => ValueSelect,
	ZeroOut => ZeroOut
	);

-- GClock
t_prcs_GClock: PROCESS
BEGIN
	FOR i IN 1 TO 2
	LOOP
		GClock <= '0';
		WAIT FOR 175000 ps;
		GClock <= '1';
		WAIT FOR 175000 ps;
	END LOOP;
	GClock <= '0';
	WAIT FOR 175000 ps;
	GClock <= '1';
WAIT;
END PROCESS t_prcs_GClock;

-- GReset
t_prcs_GReset: PROCESS
BEGIN
	GReset <= '1';
WAIT;
END PROCESS t_prcs_GReset;
-- ValueSelect[2]
t_prcs_ValueSelect_2: PROCESS
BEGIN
	ValueSelect(2) <= '0';
WAIT;
END PROCESS t_prcs_ValueSelect_2;
-- ValueSelect[1]
t_prcs_ValueSelect_1: PROCESS
BEGIN
	ValueSelect(1) <= '0';
WAIT;
END PROCESS t_prcs_ValueSelect_1;
-- ValueSelect[0]
t_prcs_ValueSelect_0: PROCESS
BEGIN
	ValueSelect(0) <= '1';
WAIT;
END PROCESS t_prcs_ValueSelect_0;
END topLevel_arch;
