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
-- Generated on "03/09/2026 16:45:47"
                                                             
-- Vhdl Test Bench(with test vectors) for design  :          control_unit
-- 
-- Simulation tool : 3rd Party
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY control_unit_vhd_vec_tst IS
END control_unit_vhd_vec_tst;
ARCHITECTURE control_unit_arch OF control_unit_vhd_vec_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL ALUOp : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL ALUsrc : STD_LOGIC;
SIGNAL Branch : STD_LOGIC;
SIGNAL clk : STD_LOGIC;
SIGNAL i_resetbar : STD_LOGIC;
SIGNAL IR : STD_LOGIC_VECTOR(5 DOWNTO 0);
SIGNAL Jump : STD_LOGIC;
SIGNAL MemRead : STD_LOGIC;
SIGNAL MemToReg : STD_LOGIC;
SIGNAL Memwrite : STD_LOGIC;
SIGNAL RegDst : STD_LOGIC;
SIGNAL RegWrite : STD_LOGIC;
COMPONENT control_unit
	PORT (
	ALUOp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
	ALUsrc : OUT STD_LOGIC;
	Branch : OUT STD_LOGIC;
	clk : IN STD_LOGIC;
	i_resetbar : IN STD_LOGIC;
	IR : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
	Jump : OUT STD_LOGIC;
	MemRead : OUT STD_LOGIC;
	MemToReg : OUT STD_LOGIC;
	Memwrite : OUT STD_LOGIC;
	RegDst : OUT STD_LOGIC;
	RegWrite : OUT STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : control_unit
	PORT MAP (
-- list connections between master ports and signals
	ALUOp => ALUOp,
	ALUsrc => ALUsrc,
	Branch => Branch,
	clk => clk,
	i_resetbar => i_resetbar,
	IR => IR,
	Jump => Jump,
	MemRead => MemRead,
	MemToReg => MemToReg,
	Memwrite => Memwrite,
	RegDst => RegDst,
	RegWrite => RegWrite
	);

-- clk
t_prcs_clk: PROCESS
BEGIN
LOOP
	clk <= '0';
	WAIT FOR 10000 ps;
	clk <= '1';
	WAIT FOR 10000 ps;
	IF (NOW >= 1000000 ps) THEN WAIT; END IF;
END LOOP;
END PROCESS t_prcs_clk;
-- IR[5]
t_prcs_IR_5: PROCESS
BEGIN
	IR(5) <= '0';
WAIT;
END PROCESS t_prcs_IR_5;
-- IR[4]
t_prcs_IR_4: PROCESS
BEGIN
	IR(4) <= '0';
WAIT;
END PROCESS t_prcs_IR_4;
-- IR[3]
t_prcs_IR_3: PROCESS
BEGIN
	IR(3) <= '0';
WAIT;
END PROCESS t_prcs_IR_3;
-- IR[2]
t_prcs_IR_2: PROCESS
BEGIN
	IR(2) <= '0';
WAIT;
END PROCESS t_prcs_IR_2;
-- IR[1]
t_prcs_IR_1: PROCESS
BEGIN
	IR(1) <= '0';
WAIT;
END PROCESS t_prcs_IR_1;
-- IR[0]
t_prcs_IR_0: PROCESS
BEGIN
	IR(0) <= '0';
WAIT;
END PROCESS t_prcs_IR_0;
END control_unit_arch;
