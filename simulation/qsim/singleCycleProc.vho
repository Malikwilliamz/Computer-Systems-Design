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

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 25.1std.0 Build 1129 10/21/2025 SC Lite Edition"

-- DATE "03/15/2026 15:05:17"

-- 
-- Device: Altera 10M08DAF484C8G Package FBGA484
-- 

-- 
-- This VHDL file should be used for Questa Altera FPGA (VHDL) only
-- 

LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_TMS~	=>  Location: PIN_H2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TCK~	=>  Location: PIN_G2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDI~	=>  Location: PIN_L4,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDO~	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_CONFIG_SEL~	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCONFIG~	=>  Location: PIN_H9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_nSTATUS~	=>  Location: PIN_G9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_CONF_DONE~	=>  Location: PIN_F8,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_TMS~~padout\ : std_logic;
SIGNAL \~ALTERA_TCK~~padout\ : std_logic;
SIGNAL \~ALTERA_TDI~~padout\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~padout\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~padout\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~padout\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~padout\ : std_logic;
SIGNAL \~ALTERA_TMS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TCK~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TDI~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	topLevel IS
    PORT (
	ValueSelect : IN std_logic_vector(2 DOWNTO 0);
	GClock : IN std_logic;
	GReset : IN std_logic;
	MuxOut : BUFFER std_logic_vector(7 DOWNTO 0);
	datawritten : BUFFER std_logic_vector(7 DOWNTO 0);
	Instruction : BUFFER std_logic_vector(31 DOWNTO 0);
	BranchOut : BUFFER std_logic;
	ZeroOut : BUFFER std_logic;
	MemWriteOut : BUFFER std_logic;
	RegWriteOut : BUFFER std_logic;
	Memreadout : BUFFER std_logic;
	MemtoRegout : BUFFER std_logic;
	ALUsrcout : BUFFER std_logic;
	ALUOpout : BUFFER std_logic_vector(1 DOWNTO 0)
	);
END topLevel;

-- Design Ports Information
-- MuxOut[0]	=>  Location: PIN_H21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MuxOut[1]	=>  Location: PIN_R13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MuxOut[2]	=>  Location: PIN_W12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MuxOut[3]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MuxOut[4]	=>  Location: PIN_AB14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MuxOut[5]	=>  Location: PIN_P13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MuxOut[6]	=>  Location: PIN_L14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MuxOut[7]	=>  Location: PIN_W14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datawritten[0]	=>  Location: PIN_L15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datawritten[1]	=>  Location: PIN_T22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datawritten[2]	=>  Location: PIN_G20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datawritten[3]	=>  Location: PIN_Y14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datawritten[4]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datawritten[5]	=>  Location: PIN_H22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datawritten[6]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datawritten[7]	=>  Location: PIN_M15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[0]	=>  Location: PIN_J11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[1]	=>  Location: PIN_P20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[2]	=>  Location: PIN_N14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[3]	=>  Location: PIN_P19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[4]	=>  Location: PIN_N22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[5]	=>  Location: PIN_P21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[6]	=>  Location: PIN_C22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[7]	=>  Location: PIN_P14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[8]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[9]	=>  Location: PIN_N21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[10]	=>  Location: PIN_P22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[11]	=>  Location: PIN_R14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[12]	=>  Location: PIN_T19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[13]	=>  Location: PIN_C21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[14]	=>  Location: PIN_AB16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[15]	=>  Location: PIN_T20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[16]	=>  Location: PIN_J22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[17]	=>  Location: PIN_G19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[18]	=>  Location: PIN_AB15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[19]	=>  Location: PIN_M22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[20]	=>  Location: PIN_U21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[21]	=>  Location: PIN_K21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[22]	=>  Location: PIN_L22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[23]	=>  Location: PIN_K22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[24]	=>  Location: PIN_M21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[25]	=>  Location: PIN_R22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[26]	=>  Location: PIN_B5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[27]	=>  Location: PIN_N18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[28]	=>  Location: PIN_M14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[29]	=>  Location: PIN_N19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[30]	=>  Location: PIN_N20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Instruction[31]	=>  Location: PIN_F22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- BranchOut	=>  Location: PIN_B3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ZeroOut	=>  Location: PIN_AA13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MemWriteOut	=>  Location: PIN_G22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RegWriteOut	=>  Location: PIN_J21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Memreadout	=>  Location: PIN_U15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MemtoRegout	=>  Location: PIN_AA16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUsrcout	=>  Location: PIN_M20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUOpout[0]	=>  Location: PIN_P18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ALUOpout[1]	=>  Location: PIN_R18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ValueSelect[0]	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ValueSelect[1]	=>  Location: PIN_U22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ValueSelect[2]	=>  Location: PIN_P15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GClock	=>  Location: PIN_M8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GReset	=>  Location: PIN_N15,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF topLevel IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_ValueSelect : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_GClock : std_logic;
SIGNAL ww_GReset : std_logic;
SIGNAL ww_MuxOut : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_datawritten : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_Instruction : std_logic_vector(31 DOWNTO 0);
SIGNAL ww_BranchOut : std_logic;
SIGNAL ww_ZeroOut : std_logic;
SIGNAL ww_MemWriteOut : std_logic;
SIGNAL ww_RegWriteOut : std_logic;
SIGNAL ww_Memreadout : std_logic;
SIGNAL ww_MemtoRegout : std_logic;
SIGNAL ww_ALUsrcout : std_logic;
SIGNAL ww_ALUOpout : std_logic_vector(1 DOWNTO 0);
SIGNAL \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\ : std_logic_vector(35 DOWNTO 0);
SIGNAL \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAIN_bus\ : std_logic_vector(17 DOWNTO 0);
SIGNAL \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\ : std_logic_vector(17 DOWNTO 0);
SIGNAL \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTAADDR_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\ : std_logic_vector(17 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \regFile|Decoder0~3clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \regFile|Decoder0~1clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \regFile|Decoder0~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \GClock~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \regFile|Decoder0~2clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \regFile|Decoder0~4clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \regFile|Decoder0~6clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \regFile|Decoder0~5clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \regFile|Decoder0~7clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \GReset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \MuxOut[0]~output_o\ : std_logic;
SIGNAL \MuxOut[1]~output_o\ : std_logic;
SIGNAL \MuxOut[2]~output_o\ : std_logic;
SIGNAL \MuxOut[3]~output_o\ : std_logic;
SIGNAL \MuxOut[4]~output_o\ : std_logic;
SIGNAL \MuxOut[5]~output_o\ : std_logic;
SIGNAL \MuxOut[6]~output_o\ : std_logic;
SIGNAL \MuxOut[7]~output_o\ : std_logic;
SIGNAL \datawritten[0]~output_o\ : std_logic;
SIGNAL \datawritten[1]~output_o\ : std_logic;
SIGNAL \datawritten[2]~output_o\ : std_logic;
SIGNAL \datawritten[3]~output_o\ : std_logic;
SIGNAL \datawritten[4]~output_o\ : std_logic;
SIGNAL \datawritten[5]~output_o\ : std_logic;
SIGNAL \datawritten[6]~output_o\ : std_logic;
SIGNAL \datawritten[7]~output_o\ : std_logic;
SIGNAL \Instruction[0]~output_o\ : std_logic;
SIGNAL \Instruction[1]~output_o\ : std_logic;
SIGNAL \Instruction[2]~output_o\ : std_logic;
SIGNAL \Instruction[3]~output_o\ : std_logic;
SIGNAL \Instruction[4]~output_o\ : std_logic;
SIGNAL \Instruction[5]~output_o\ : std_logic;
SIGNAL \Instruction[6]~output_o\ : std_logic;
SIGNAL \Instruction[7]~output_o\ : std_logic;
SIGNAL \Instruction[8]~output_o\ : std_logic;
SIGNAL \Instruction[9]~output_o\ : std_logic;
SIGNAL \Instruction[10]~output_o\ : std_logic;
SIGNAL \Instruction[11]~output_o\ : std_logic;
SIGNAL \Instruction[12]~output_o\ : std_logic;
SIGNAL \Instruction[13]~output_o\ : std_logic;
SIGNAL \Instruction[14]~output_o\ : std_logic;
SIGNAL \Instruction[15]~output_o\ : std_logic;
SIGNAL \Instruction[16]~output_o\ : std_logic;
SIGNAL \Instruction[17]~output_o\ : std_logic;
SIGNAL \Instruction[18]~output_o\ : std_logic;
SIGNAL \Instruction[19]~output_o\ : std_logic;
SIGNAL \Instruction[20]~output_o\ : std_logic;
SIGNAL \Instruction[21]~output_o\ : std_logic;
SIGNAL \Instruction[22]~output_o\ : std_logic;
SIGNAL \Instruction[23]~output_o\ : std_logic;
SIGNAL \Instruction[24]~output_o\ : std_logic;
SIGNAL \Instruction[25]~output_o\ : std_logic;
SIGNAL \Instruction[26]~output_o\ : std_logic;
SIGNAL \Instruction[27]~output_o\ : std_logic;
SIGNAL \Instruction[28]~output_o\ : std_logic;
SIGNAL \Instruction[29]~output_o\ : std_logic;
SIGNAL \Instruction[30]~output_o\ : std_logic;
SIGNAL \Instruction[31]~output_o\ : std_logic;
SIGNAL \BranchOut~output_o\ : std_logic;
SIGNAL \ZeroOut~output_o\ : std_logic;
SIGNAL \MemWriteOut~output_o\ : std_logic;
SIGNAL \RegWriteOut~output_o\ : std_logic;
SIGNAL \Memreadout~output_o\ : std_logic;
SIGNAL \MemtoRegout~output_o\ : std_logic;
SIGNAL \ALUsrcout~output_o\ : std_logic;
SIGNAL \ALUOpout[0]~output_o\ : std_logic;
SIGNAL \ALUOpout[1]~output_o\ : std_logic;
SIGNAL \ValueSelect[2]~input_o\ : std_logic;
SIGNAL \ValueSelect[1]~input_o\ : std_logic;
SIGNAL \ValueSelect[0]~input_o\ : std_logic;
SIGNAL \mux_out|sA~0_combout\ : std_logic;
SIGNAL \GClock~input_o\ : std_logic;
SIGNAL \GClock~inputclkctrl_outclk\ : std_logic;
SIGNAL \PCALU1|gen_adders:5:fa|ha2|o_result~combout\ : std_logic;
SIGNAL \PCALU1|gen_adders:5:fa|ha2|o_carry~combout\ : std_logic;
SIGNAL \pcmux2|o[7]~5_combout\ : std_logic;
SIGNAL \pcmux2|o[7]~6_combout\ : std_logic;
SIGNAL \GReset~input_o\ : std_logic;
SIGNAL \GReset~inputclkctrl_outclk\ : std_logic;
SIGNAL \PC|PCreg|gen_bits:7:bit_ff|int_q~q\ : std_logic;
SIGNAL \pcmux2|o[6]~4_combout\ : std_logic;
SIGNAL \PC|PCreg|gen_bits:6:bit_ff|int_q~q\ : std_logic;
SIGNAL \pcmux2|o[5]~3_combout\ : std_logic;
SIGNAL \PC|PCreg|gen_bits:5:bit_ff|int_q~q\ : std_logic;
SIGNAL \PCALU1|gen_adders:4:fa|ha2|o_result~combout\ : std_logic;
SIGNAL \pcmux2|o[4]~2_combout\ : std_logic;
SIGNAL \PC|PCreg|gen_bits:4:bit_ff|int_q~q\ : std_logic;
SIGNAL \pcmux2|o[3]~1_combout\ : std_logic;
SIGNAL \PC|PCreg|gen_bits:3:bit_ff|int_q~q\ : std_logic;
SIGNAL \controller|ALUOp[0]~0_combout\ : std_logic;
SIGNAL \controller|Jump~0_combout\ : std_logic;
SIGNAL \pcmux2|o[2]~0_combout\ : std_logic;
SIGNAL \PC|PCreg|gen_bits:2:bit_ff|int_q~q\ : std_logic;
SIGNAL \PC|PCreg|gen_bits:1:bit_ff|int_q~q\ : std_logic;
SIGNAL \PC|PCreg|gen_bits:0:bit_ff|int_q~q\ : std_logic;
SIGNAL \mux_out|sC~0_combout\ : std_logic;
SIGNAL \mux_out|sD~0_combout\ : std_logic;
SIGNAL \controller|Memwrite~0_combout\ : std_logic;
SIGNAL \controller|Memwrite~1_combout\ : std_logic;
SIGNAL \mux|o[2]~1_combout\ : std_logic;
SIGNAL \mux|o[0]~0_combout\ : std_logic;
SIGNAL \mux|o[1]~2_combout\ : std_logic;
SIGNAL \regFile|Decoder0~0_combout\ : std_logic;
SIGNAL \regFile|Decoder0~0clkctrl_outclk\ : std_logic;
SIGNAL \regFile|registers[5][0]~combout\ : std_logic;
SIGNAL \regFile|Decoder0~2_combout\ : std_logic;
SIGNAL \regFile|Decoder0~2clkctrl_outclk\ : std_logic;
SIGNAL \regFile|registers[4][0]~combout\ : std_logic;
SIGNAL \regFile|Decoder0~1_combout\ : std_logic;
SIGNAL \regFile|Decoder0~1clkctrl_outclk\ : std_logic;
SIGNAL \regFile|registers[6][0]~combout\ : std_logic;
SIGNAL \regFile|Mux7~0_combout\ : std_logic;
SIGNAL \regFile|Mux7~1_combout\ : std_logic;
SIGNAL \regFile|Decoder0~7_combout\ : std_logic;
SIGNAL \regFile|Decoder0~7clkctrl_outclk\ : std_logic;
SIGNAL \regFile|registers[3][0]~combout\ : std_logic;
SIGNAL \regFile|Decoder0~4_combout\ : std_logic;
SIGNAL \regFile|Decoder0~4clkctrl_outclk\ : std_logic;
SIGNAL \regFile|registers[2][0]~combout\ : std_logic;
SIGNAL \regFile|Decoder0~5_combout\ : std_logic;
SIGNAL \regFile|Decoder0~5clkctrl_outclk\ : std_logic;
SIGNAL \regFile|registers[1][0]~combout\ : std_logic;
SIGNAL \regFile|Decoder0~6_combout\ : std_logic;
SIGNAL \regFile|Decoder0~6clkctrl_outclk\ : std_logic;
SIGNAL \regFile|registers[0][0]~combout\ : std_logic;
SIGNAL \regFile|Mux7~2_combout\ : std_logic;
SIGNAL \regFile|Mux7~3_combout\ : std_logic;
SIGNAL \regFile|Mux7~4_combout\ : std_logic;
SIGNAL \ALUcont|operation~1_combout\ : std_logic;
SIGNAL \ALUcont|operation[0]~0_combout\ : std_logic;
SIGNAL \muxz|o[0]~0_combout\ : std_logic;
SIGNAL \ALU|mux8|o~0_combout\ : std_logic;
SIGNAL \ALU|mux8|o~1_combout\ : std_logic;
SIGNAL \controller|MemRead~0_combout\ : std_logic;
SIGNAL \regFile|registers[3][3]~combout\ : std_logic;
SIGNAL \regFile|registers[1][3]~combout\ : std_logic;
SIGNAL \regFile|registers[0][3]~combout\ : std_logic;
SIGNAL \regFile|Mux12~2_combout\ : std_logic;
SIGNAL \regFile|Mux12~3_combout\ : std_logic;
SIGNAL \regFile|registers[5][3]~combout\ : std_logic;
SIGNAL \regFile|Decoder0~3_combout\ : std_logic;
SIGNAL \regFile|Decoder0~3clkctrl_outclk\ : std_logic;
SIGNAL \regFile|registers[7][3]~combout\ : std_logic;
SIGNAL \regFile|registers[6][3]~combout\ : std_logic;
SIGNAL \regFile|registers[4][3]~combout\ : std_logic;
SIGNAL \regFile|Mux12~0_combout\ : std_logic;
SIGNAL \regFile|Mux12~1_combout\ : std_logic;
SIGNAL \regFile|Mux12~4_combout\ : std_logic;
SIGNAL \muxz|o[3]~3_combout\ : std_logic;
SIGNAL \ALU|mux8|o~7_combout\ : std_logic;
SIGNAL \regFile|registers[7][1]~combout\ : std_logic;
SIGNAL \regFile|registers[4][1]~combout\ : std_logic;
SIGNAL \regFile|Mux14~0_combout\ : std_logic;
SIGNAL \regFile|registers[5][1]~combout\ : std_logic;
SIGNAL \regFile|Mux14~1_combout\ : std_logic;
SIGNAL \regFile|registers[3][1]~combout\ : std_logic;
SIGNAL \regFile|registers[2][1]~combout\ : std_logic;
SIGNAL \regFile|registers[1][1]~combout\ : std_logic;
SIGNAL \regFile|registers[0][1]~combout\ : std_logic;
SIGNAL \regFile|Mux14~2_combout\ : std_logic;
SIGNAL \regFile|Mux14~3_combout\ : std_logic;
SIGNAL \regFile|Mux14~4_combout\ : std_logic;
SIGNAL \muxz|o[1]~1_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~1\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~4\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~7\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~9_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:3:fa|ha2|o_result~0_combout\ : std_logic;
SIGNAL \regFile|registers[7][2]~combout\ : std_logic;
SIGNAL \regFile|registers[5][2]~combout\ : std_logic;
SIGNAL \regFile|registers[4][2]~combout\ : std_logic;
SIGNAL \regFile|registers[6][2]~combout\ : std_logic;
SIGNAL \regFile|Mux5~0_combout\ : std_logic;
SIGNAL \regFile|Mux5~1_combout\ : std_logic;
SIGNAL \regFile|registers[2][2]~combout\ : std_logic;
SIGNAL \regFile|registers[1][2]~combout\ : std_logic;
SIGNAL \regFile|registers[0][2]~combout\ : std_logic;
SIGNAL \regFile|Mux5~2_combout\ : std_logic;
SIGNAL \regFile|Mux5~3_combout\ : std_logic;
SIGNAL \regFile|Mux5~4_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~3_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~5_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~6_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~8_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:2:fa|o_carry~0_combout\ : std_logic;
SIGNAL \ALU|mux8|o~8_combout\ : std_logic;
SIGNAL \regFile|registers[2][4]~combout\ : std_logic;
SIGNAL \regFile|registers[3][4]~combout\ : std_logic;
SIGNAL \regFile|registers[0][4]~combout\ : std_logic;
SIGNAL \regFile|registers[1][4]~combout\ : std_logic;
SIGNAL \regFile|Mux11~2_combout\ : std_logic;
SIGNAL \regFile|Mux11~3_combout\ : std_logic;
SIGNAL \regFile|registers[7][4]~combout\ : std_logic;
SIGNAL \regFile|registers[5][4]~combout\ : std_logic;
SIGNAL \regFile|registers[4][4]~combout\ : std_logic;
SIGNAL \regFile|Mux11~0_combout\ : std_logic;
SIGNAL \regFile|Mux11~1_combout\ : std_logic;
SIGNAL \regFile|Mux11~4_combout\ : std_logic;
SIGNAL \regFile|registers[2][7]~combout\ : std_logic;
SIGNAL \regFile|registers[0][7]~combout\ : std_logic;
SIGNAL \regFile|registers[1][7]~combout\ : std_logic;
SIGNAL \regFile|Mux8~2_combout\ : std_logic;
SIGNAL \regFile|Mux8~3_combout\ : std_logic;
SIGNAL \regFile|registers[5][7]~combout\ : std_logic;
SIGNAL \regFile|registers[7][7]~combout\ : std_logic;
SIGNAL \regFile|registers[4][7]~combout\ : std_logic;
SIGNAL \regFile|registers[6][7]~combout\ : std_logic;
SIGNAL \regFile|Mux8~0_combout\ : std_logic;
SIGNAL \regFile|Mux8~1_combout\ : std_logic;
SIGNAL \regFile|Mux8~4_combout\ : std_logic;
SIGNAL \writemux|o[7]~3_combout\ : std_logic;
SIGNAL \controller|RegWrite~0_combout\ : std_logic;
SIGNAL \regFile|dff|gen_bits:7:bit_ff|int_q~q\ : std_logic;
SIGNAL \regFile|registers[3][7]~combout\ : std_logic;
SIGNAL \regFile|Mux0~2_combout\ : std_logic;
SIGNAL \regFile|Mux0~3_combout\ : std_logic;
SIGNAL \regFile|Mux0~0_combout\ : std_logic;
SIGNAL \regFile|Mux0~1_combout\ : std_logic;
SIGNAL \regFile|Mux0~4_combout\ : std_logic;
SIGNAL \muxz|o[7]~7_combout\ : std_logic;
SIGNAL \ALU|mux8|o~15_combout\ : std_logic;
SIGNAL \muxz|o[4]~4_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~10\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~12\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~15\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~18\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~20_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~0_combout\ : std_logic;
SIGNAL \regFile|registers[4][6]~combout\ : std_logic;
SIGNAL \regFile|registers[6][6]~combout\ : std_logic;
SIGNAL \regFile|Mux1~0_combout\ : std_logic;
SIGNAL \regFile|registers[5][6]~combout\ : std_logic;
SIGNAL \regFile|registers[7][6]~combout\ : std_logic;
SIGNAL \regFile|Mux1~1_combout\ : std_logic;
SIGNAL \regFile|registers[2][6]~combout\ : std_logic;
SIGNAL \regFile|registers[1][6]~combout\ : std_logic;
SIGNAL \regFile|registers[0][6]~combout\ : std_logic;
SIGNAL \regFile|Mux1~2_combout\ : std_logic;
SIGNAL \regFile|Mux1~3_combout\ : std_logic;
SIGNAL \regFile|Mux1~4_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~17_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~19_combout\ : std_logic;
SIGNAL \regFile|registers[5][5]~combout\ : std_logic;
SIGNAL \regFile|registers[7][5]~combout\ : std_logic;
SIGNAL \regFile|registers[6][5]~combout\ : std_logic;
SIGNAL \regFile|registers[4][5]~combout\ : std_logic;
SIGNAL \regFile|Mux2~0_combout\ : std_logic;
SIGNAL \regFile|Mux2~1_combout\ : std_logic;
SIGNAL \regFile|registers[2][5]~combout\ : std_logic;
SIGNAL \regFile|registers[1][5]~combout\ : std_logic;
SIGNAL \regFile|registers[0][5]~combout\ : std_logic;
SIGNAL \regFile|Mux2~2_combout\ : std_logic;
SIGNAL \regFile|Mux2~3_combout\ : std_logic;
SIGNAL \regFile|Mux2~4_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~14_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~16_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:3:fa|o_carry~0_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~11_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~13_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:3:fa|o_carry~1_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:3:fa|o_carry~2_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:4:fa|o_carry~0_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:5:fa|o_carry~0_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~combout\ : std_logic;
SIGNAL \ALU|mux8|o~16_combout\ : std_logic;
SIGNAL \writemux|o[6]~4_combout\ : std_logic;
SIGNAL \regFile|dff|gen_bits:6:bit_ff|int_q~q\ : std_logic;
SIGNAL \regFile|registers[3][6]~combout\ : std_logic;
SIGNAL \regFile|Mux9~2_combout\ : std_logic;
SIGNAL \regFile|Mux9~3_combout\ : std_logic;
SIGNAL \regFile|Mux9~0_combout\ : std_logic;
SIGNAL \regFile|Mux9~1_combout\ : std_logic;
SIGNAL \regFile|Mux9~4_combout\ : std_logic;
SIGNAL \muxz|o[6]~6_combout\ : std_logic;
SIGNAL \ALU|mux8|o~13_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:6:fa|ha2|o_result~0_combout\ : std_logic;
SIGNAL \ALU|mux8|o~14_combout\ : std_logic;
SIGNAL \writemux|o[5]~2_combout\ : std_logic;
SIGNAL \regFile|dff|gen_bits:5:bit_ff|int_q~q\ : std_logic;
SIGNAL \regFile|registers[3][5]~combout\ : std_logic;
SIGNAL \regFile|Mux10~2_combout\ : std_logic;
SIGNAL \regFile|Mux10~3_combout\ : std_logic;
SIGNAL \regFile|Mux10~0_combout\ : std_logic;
SIGNAL \regFile|Mux10~1_combout\ : std_logic;
SIGNAL \regFile|Mux10~4_combout\ : std_logic;
SIGNAL \muxz|o[5]~5_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:5:fa|ha2|o_result~0_combout\ : std_logic;
SIGNAL \ALU|mux8|o~11_combout\ : std_logic;
SIGNAL \ALU|mux8|o~12_combout\ : std_logic;
SIGNAL \writemux|o[4]~1_combout\ : std_logic;
SIGNAL \regFile|dff|gen_bits:4:bit_ff|int_q~q\ : std_logic;
SIGNAL \regFile|registers[6][4]~combout\ : std_logic;
SIGNAL \regFile|Mux3~0_combout\ : std_logic;
SIGNAL \regFile|Mux3~1_combout\ : std_logic;
SIGNAL \regFile|Mux3~2_combout\ : std_logic;
SIGNAL \regFile|Mux3~3_combout\ : std_logic;
SIGNAL \regFile|Mux3~4_combout\ : std_logic;
SIGNAL \ALU|mux8|o~9_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:3:fa|o_carry~3_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:4:fa|ha2|o_result~0_combout\ : std_logic;
SIGNAL \ALU|mux8|o~10_combout\ : std_logic;
SIGNAL \writemux|o[2]~7_combout\ : std_logic;
SIGNAL \regFile|dff|gen_bits:2:bit_ff|int_q~q\ : std_logic;
SIGNAL \regFile|registers[3][2]~combout\ : std_logic;
SIGNAL \regFile|Mux13~2_combout\ : std_logic;
SIGNAL \regFile|Mux13~3_combout\ : std_logic;
SIGNAL \regFile|Mux13~0_combout\ : std_logic;
SIGNAL \regFile|Mux13~1_combout\ : std_logic;
SIGNAL \regFile|Mux13~4_combout\ : std_logic;
SIGNAL \muxz|o[2]~2_combout\ : std_logic;
SIGNAL \ALU|mux8|o~5_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:2:fa|ha2|o_result~2_combout\ : std_logic;
SIGNAL \ALU|mux8|o~6_combout\ : std_logic;
SIGNAL \writemux|o[1]~6_combout\ : std_logic;
SIGNAL \regFile|dff|gen_bits:1:bit_ff|int_q~q\ : std_logic;
SIGNAL \regFile|registers[6][1]~combout\ : std_logic;
SIGNAL \regFile|Mux6~0_combout\ : std_logic;
SIGNAL \regFile|Mux6~1_combout\ : std_logic;
SIGNAL \regFile|Mux6~2_combout\ : std_logic;
SIGNAL \regFile|Mux6~3_combout\ : std_logic;
SIGNAL \regFile|Mux6~4_combout\ : std_logic;
SIGNAL \ALU|mux8|o~3_combout\ : std_logic;
SIGNAL \ALU|adder_sub|gen_adders:1:fa|ha2|o_result~combout\ : std_logic;
SIGNAL \ALU|mux8|o~4_combout\ : std_logic;
SIGNAL \writemux|o[3]~5_combout\ : std_logic;
SIGNAL \regFile|dff|gen_bits:3:bit_ff|int_q~q\ : std_logic;
SIGNAL \regFile|registers[2][3]~combout\ : std_logic;
SIGNAL \regFile|Mux4~2_combout\ : std_logic;
SIGNAL \regFile|Mux4~3_combout\ : std_logic;
SIGNAL \regFile|Mux4~0_combout\ : std_logic;
SIGNAL \regFile|Mux4~1_combout\ : std_logic;
SIGNAL \regFile|Mux4~4_combout\ : std_logic;
SIGNAL \ALU|adder_sub|WideOr0~1_combout\ : std_logic;
SIGNAL \ALU|adder_sub|WideOr0~0_combout\ : std_logic;
SIGNAL \ALU|adder_sub|int_b~0_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~0_combout\ : std_logic;
SIGNAL \ALU|adder_sub|Add0~2_combout\ : std_logic;
SIGNAL \ALU|mux8|o~2_combout\ : std_logic;
SIGNAL \writemux|o[0]~0_combout\ : std_logic;
SIGNAL \regFile|dff|gen_bits:0:bit_ff|int_q~q\ : std_logic;
SIGNAL \regFile|registers[7][0]~combout\ : std_logic;
SIGNAL \regFile|Mux15~0_combout\ : std_logic;
SIGNAL \regFile|Mux15~1_combout\ : std_logic;
SIGNAL \regFile|Mux15~2_combout\ : std_logic;
SIGNAL \regFile|Mux15~3_combout\ : std_logic;
SIGNAL \regFile|Mux15~4_combout\ : std_logic;
SIGNAL \mux_out|o[0]~0_combout\ : std_logic;
SIGNAL \mux_out|o[0]~1_combout\ : std_logic;
SIGNAL \mux_out|o[0]~2_combout\ : std_logic;
SIGNAL \mux_out|o[0]~3_combout\ : std_logic;
SIGNAL \mux_out|sB~0_combout\ : std_logic;
SIGNAL \mux_out|o[0]~4_combout\ : std_logic;
SIGNAL \mux_out|sE~0_combout\ : std_logic;
SIGNAL \mux_out|o[0]~5_combout\ : std_logic;
SIGNAL \mux_out|sF[1]~0_combout\ : std_logic;
SIGNAL \mux_out|o~6_combout\ : std_logic;
SIGNAL \mux_out|o~7_combout\ : std_logic;
SIGNAL \mux_out|o~8_combout\ : std_logic;
SIGNAL \mux_out|sF[2]~1_combout\ : std_logic;
SIGNAL \mux_out|o~9_combout\ : std_logic;
SIGNAL \mux_out|o~10_combout\ : std_logic;
SIGNAL \mux_out|o~11_combout\ : std_logic;
SIGNAL \mux_out|o~12_combout\ : std_logic;
SIGNAL \mux_out|o~13_combout\ : std_logic;
SIGNAL \mux_out|o~14_combout\ : std_logic;
SIGNAL \mux_out|o~16_combout\ : std_logic;
SIGNAL \mux_out|o~15_combout\ : std_logic;
SIGNAL \mux_out|o~17_combout\ : std_logic;
SIGNAL \mux_out|o~18_combout\ : std_logic;
SIGNAL \mux_out|o~19_combout\ : std_logic;
SIGNAL \mux_out|o~20_combout\ : std_logic;
SIGNAL \mux_out|o~21_combout\ : std_logic;
SIGNAL \mux_out|o~22_combout\ : std_logic;
SIGNAL \mux_out|o~23_combout\ : std_logic;
SIGNAL \mux_out|o~24_combout\ : std_logic;
SIGNAL \mux_out|o~25_combout\ : std_logic;
SIGNAL \mux_out|o~26_combout\ : std_logic;
SIGNAL \ALU|WideOr0~0_combout\ : std_logic;
SIGNAL \ALU|WideOr0~1_combout\ : std_logic;
SIGNAL \ALU|WideOr0~combout\ : std_logic;
SIGNAL \controller|Memwrite~2_combout\ : std_logic;
SIGNAL \controller|ALUOp[0]~1_combout\ : std_logic;
SIGNAL \instructions|u1|srom|rom_block|auto_generated|q_a\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \mux_out|sA\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \controller|ALUOp\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \mux_out|sB\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALUcont|operation\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \mux_out|sE\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALU|ALT_INV_WideOr0~combout\ : std_logic;
SIGNAL \controller|ALT_INV_ALUOp\ : std_logic_vector(1 DOWNTO 1);

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_ValueSelect <= ValueSelect;
ww_GClock <= GClock;
ww_GReset <= GReset;
MuxOut <= ww_MuxOut;
datawritten <= ww_datawritten;
Instruction <= ww_Instruction;
BranchOut <= ww_BranchOut;
ZeroOut <= ww_ZeroOut;
MemWriteOut <= ww_MemWriteOut;
RegWriteOut <= ww_RegWriteOut;
Memreadout <= ww_Memreadout;
MemtoRegout <= ww_MemtoRegout;
ALUsrcout <= ww_ALUsrcout;
ALUOpout <= ww_ALUOpout;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (\PC|PCreg|gen_bits:7:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:6:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:5:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:4:bit_ff|int_q~q\ & 
\PC|PCreg|gen_bits:3:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:2:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:1:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:0:bit_ff|int_q~q\);

\instructions|u1|srom|rom_block|auto_generated|q_a\(0) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(0);
\instructions|u1|srom|rom_block|auto_generated|q_a\(1) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(1);
\instructions|u1|srom|rom_block|auto_generated|q_a\(2) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(2);
\instructions|u1|srom|rom_block|auto_generated|q_a\(3) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(3);
\instructions|u1|srom|rom_block|auto_generated|q_a\(4) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(4);
\instructions|u1|srom|rom_block|auto_generated|q_a\(5) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(5);
\instructions|u1|srom|rom_block|auto_generated|q_a\(6) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(6);
\instructions|u1|srom|rom_block|auto_generated|q_a\(7) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(7);
\instructions|u1|srom|rom_block|auto_generated|q_a\(8) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(8);
\instructions|u1|srom|rom_block|auto_generated|q_a\(9) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(9);
\instructions|u1|srom|rom_block|auto_generated|q_a\(10) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(10);
\instructions|u1|srom|rom_block|auto_generated|q_a\(11) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(11);
\instructions|u1|srom|rom_block|auto_generated|q_a\(14) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(12);
\instructions|u1|srom|rom_block|auto_generated|q_a\(15) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(13);
\instructions|u1|srom|rom_block|auto_generated|q_a\(19) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(14);
\instructions|u1|srom|rom_block|auto_generated|q_a\(20) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(15);
\instructions|u1|srom|rom_block|auto_generated|q_a\(21) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(16);
\instructions|u1|srom|rom_block|auto_generated|q_a\(22) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(17);
\instructions|u1|srom|rom_block|auto_generated|q_a\(23) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(18);
\instructions|u1|srom|rom_block|auto_generated|q_a\(24) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(19);
\instructions|u1|srom|rom_block|auto_generated|q_a\(25) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(20);

\datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAIN_bus\ <= (gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & \regFile|Mux8~4_combout\ & \regFile|Mux9~4_combout\ & \regFile|Mux10~4_combout\ & \regFile|Mux11~4_combout\ & 
\regFile|Mux12~4_combout\ & \regFile|Mux13~4_combout\ & \regFile|Mux14~4_combout\ & \regFile|Mux15~4_combout\);

\datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (\ALU|mux8|o~16_combout\ & \ALU|mux8|o~14_combout\ & \ALU|mux8|o~12_combout\ & \ALU|mux8|o~10_combout\ & \ALU|mux8|o~8_combout\ & \ALU|mux8|o~6_combout\ & 
\ALU|mux8|o~4_combout\ & \ALU|mux8|o~2_combout\);

\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(0) <= \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(0);
\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(1) <= \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(1);
\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(2) <= \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(2);
\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(3) <= \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(3);
\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(4) <= \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(4);
\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(5) <= \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(5);
\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(6) <= \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(6);
\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(7) <= \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\(7);

\instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTAADDR_bus\ <= (\PC|PCreg|gen_bits:7:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:6:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:5:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:4:bit_ff|int_q~q\ & 
\PC|PCreg|gen_bits:3:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:2:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:1:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:0:bit_ff|int_q~q\);

\instructions|u1|srom|rom_block|auto_generated|q_a\(12) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(0);
\instructions|u1|srom|rom_block|auto_generated|q_a\(13) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(1);
\instructions|u1|srom|rom_block|auto_generated|q_a\(16) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(2);
\instructions|u1|srom|rom_block|auto_generated|q_a\(17) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(3);
\instructions|u1|srom|rom_block|auto_generated|q_a\(18) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(4);
\instructions|u1|srom|rom_block|auto_generated|q_a\(26) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(5);
\instructions|u1|srom|rom_block|auto_generated|q_a\(27) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(6);
\instructions|u1|srom|rom_block|auto_generated|q_a\(28) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(7);
\instructions|u1|srom|rom_block|auto_generated|q_a\(29) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(8);
\instructions|u1|srom|rom_block|auto_generated|q_a\(30) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(9);
\instructions|u1|srom|rom_block|auto_generated|q_a\(31) <= \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\(10);

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\regFile|Decoder0~3clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \regFile|Decoder0~3_combout\);

\regFile|Decoder0~1clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \regFile|Decoder0~1_combout\);

\regFile|Decoder0~0clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \regFile|Decoder0~0_combout\);

\GClock~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \GClock~input_o\);

\regFile|Decoder0~2clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \regFile|Decoder0~2_combout\);

\regFile|Decoder0~4clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \regFile|Decoder0~4_combout\);

\regFile|Decoder0~6clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \regFile|Decoder0~6_combout\);

\regFile|Decoder0~5clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \regFile|Decoder0~5_combout\);

\regFile|Decoder0~7clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \regFile|Decoder0~7_combout\);

\GReset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \GReset~input_o\);
\ALU|ALT_INV_WideOr0~combout\ <= NOT \ALU|WideOr0~combout\;
\controller|ALT_INV_ALUOp\(1) <= NOT \controller|ALUOp\(1);
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: LCCOMB_X11_Y15_N20
\~QUARTUS_CREATED_GND~I\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~QUARTUS_CREATED_GND~I_combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~QUARTUS_CREATED_GND~I_combout\);

-- Location: IOOBUF_X31_Y9_N2
\MuxOut[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \mux_out|o[0]~5_combout\,
	devoe => ww_devoe,
	o => \MuxOut[0]~output_o\);

-- Location: IOOBUF_X22_Y0_N16
\MuxOut[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \mux_out|o~8_combout\,
	devoe => ww_devoe,
	o => \MuxOut[1]~output_o\);

-- Location: IOOBUF_X19_Y0_N23
\MuxOut[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \mux_out|o~11_combout\,
	devoe => ww_devoe,
	o => \MuxOut[2]~output_o\);

-- Location: IOOBUF_X22_Y0_N2
\MuxOut[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \mux_out|o~14_combout\,
	devoe => ww_devoe,
	o => \MuxOut[3]~output_o\);

-- Location: IOOBUF_X22_Y0_N23
\MuxOut[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \mux_out|o~17_combout\,
	devoe => ww_devoe,
	o => \MuxOut[4]~output_o\);

-- Location: IOOBUF_X22_Y0_N9
\MuxOut[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \mux_out|o~20_combout\,
	devoe => ww_devoe,
	o => \MuxOut[5]~output_o\);

-- Location: IOOBUF_X31_Y17_N23
\MuxOut[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \mux_out|o~23_combout\,
	devoe => ww_devoe,
	o => \MuxOut[6]~output_o\);

-- Location: IOOBUF_X19_Y0_N2
\MuxOut[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \mux_out|o~26_combout\,
	devoe => ww_devoe,
	o => \MuxOut[7]~output_o\);

-- Location: IOOBUF_X31_Y17_N16
\datawritten[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(0),
	devoe => ww_devoe,
	o => \datawritten[0]~output_o\);

-- Location: IOOBUF_X31_Y2_N2
\datawritten[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(1),
	devoe => ww_devoe,
	o => \datawritten[1]~output_o\);

-- Location: IOOBUF_X31_Y12_N23
\datawritten[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(2),
	devoe => ww_devoe,
	o => \datawritten[2]~output_o\);

-- Location: IOOBUF_X24_Y0_N16
\datawritten[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(3),
	devoe => ww_devoe,
	o => \datawritten[3]~output_o\);

-- Location: IOOBUF_X24_Y25_N9
\datawritten[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(4),
	devoe => ww_devoe,
	o => \datawritten[4]~output_o\);

-- Location: IOOBUF_X31_Y9_N9
\datawritten[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(5),
	devoe => ww_devoe,
	o => \datawritten[5]~output_o\);

-- Location: IOOBUF_X31_Y13_N9
\datawritten[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(6),
	devoe => ww_devoe,
	o => \datawritten[6]~output_o\);

-- Location: IOOBUF_X31_Y13_N23
\datawritten[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(7),
	devoe => ww_devoe,
	o => \datawritten[7]~output_o\);

-- Location: IOOBUF_X22_Y25_N16
\Instruction[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(0),
	devoe => ww_devoe,
	o => \Instruction[0]~output_o\);

-- Location: IOOBUF_X31_Y6_N2
\Instruction[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(1),
	devoe => ww_devoe,
	o => \Instruction[1]~output_o\);

-- Location: IOOBUF_X31_Y9_N23
\Instruction[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(2),
	devoe => ww_devoe,
	o => \Instruction[2]~output_o\);

-- Location: IOOBUF_X31_Y6_N9
\Instruction[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(3),
	devoe => ww_devoe,
	o => \Instruction[3]~output_o\);

-- Location: IOOBUF_X31_Y5_N2
\Instruction[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(4),
	devoe => ww_devoe,
	o => \Instruction[4]~output_o\);

-- Location: IOOBUF_X31_Y5_N9
\Instruction[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(5),
	devoe => ww_devoe,
	o => \Instruction[5]~output_o\);

-- Location: IOOBUF_X31_Y15_N2
\Instruction[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(6),
	devoe => ww_devoe,
	o => \Instruction[6]~output_o\);

-- Location: IOOBUF_X31_Y5_N16
\Instruction[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(7),
	devoe => ww_devoe,
	o => \Instruction[7]~output_o\);

-- Location: IOOBUF_X24_Y0_N9
\Instruction[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(8),
	devoe => ww_devoe,
	o => \Instruction[8]~output_o\);

-- Location: IOOBUF_X31_Y7_N9
\Instruction[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(9),
	devoe => ww_devoe,
	o => \Instruction[9]~output_o\);

-- Location: IOOBUF_X31_Y4_N2
\Instruction[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(10),
	devoe => ww_devoe,
	o => \Instruction[10]~output_o\);

-- Location: IOOBUF_X31_Y2_N16
\Instruction[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(11),
	devoe => ww_devoe,
	o => \Instruction[11]~output_o\);

-- Location: IOOBUF_X31_Y3_N23
\Instruction[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(12),
	devoe => ww_devoe,
	o => \Instruction[12]~output_o\);

-- Location: IOOBUF_X31_Y17_N2
\Instruction[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(13),
	devoe => ww_devoe,
	o => \Instruction[13]~output_o\);

-- Location: IOOBUF_X27_Y0_N16
\Instruction[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(14),
	devoe => ww_devoe,
	o => \Instruction[14]~output_o\);

-- Location: IOOBUF_X31_Y3_N9
\Instruction[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(15),
	devoe => ww_devoe,
	o => \Instruction[15]~output_o\);

-- Location: IOOBUF_X31_Y11_N9
\Instruction[16]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	devoe => ww_devoe,
	o => \Instruction[16]~output_o\);

-- Location: IOOBUF_X31_Y12_N16
\Instruction[17]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	devoe => ww_devoe,
	o => \Instruction[17]~output_o\);

-- Location: IOOBUF_X24_Y0_N30
\Instruction[18]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	devoe => ww_devoe,
	o => \Instruction[18]~output_o\);

-- Location: IOOBUF_X31_Y7_N2
\Instruction[19]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(19),
	devoe => ww_devoe,
	o => \Instruction[19]~output_o\);

-- Location: IOOBUF_X31_Y4_N23
\Instruction[20]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(20),
	devoe => ww_devoe,
	o => \Instruction[20]~output_o\);

-- Location: IOOBUF_X31_Y11_N16
\Instruction[21]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	devoe => ww_devoe,
	o => \Instruction[21]~output_o\);

-- Location: IOOBUF_X31_Y7_N16
\Instruction[22]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	devoe => ww_devoe,
	o => \Instruction[22]~output_o\);

-- Location: IOOBUF_X31_Y11_N23
\Instruction[23]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	devoe => ww_devoe,
	o => \Instruction[23]~output_o\);

-- Location: IOOBUF_X31_Y7_N23
\Instruction[24]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(24),
	devoe => ww_devoe,
	o => \Instruction[24]~output_o\);

-- Location: IOOBUF_X31_Y4_N9
\Instruction[25]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(25),
	devoe => ww_devoe,
	o => \Instruction[25]~output_o\);

-- Location: IOOBUF_X6_Y10_N9
\Instruction[26]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(26),
	devoe => ww_devoe,
	o => \Instruction[26]~output_o\);

-- Location: IOOBUF_X31_Y14_N23
\Instruction[27]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(27),
	devoe => ww_devoe,
	o => \Instruction[27]~output_o\);

-- Location: IOOBUF_X31_Y13_N16
\Instruction[28]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(28),
	devoe => ww_devoe,
	o => \Instruction[28]~output_o\);

-- Location: IOOBUF_X31_Y14_N16
\Instruction[29]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(29),
	devoe => ww_devoe,
	o => \Instruction[29]~output_o\);

-- Location: IOOBUF_X31_Y14_N2
\Instruction[30]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(30),
	devoe => ww_devoe,
	o => \Instruction[30]~output_o\);

-- Location: IOOBUF_X31_Y12_N2
\Instruction[31]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	devoe => ww_devoe,
	o => \Instruction[31]~output_o\);

-- Location: IOOBUF_X11_Y25_N30
\BranchOut~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \BranchOut~output_o\);

-- Location: IOOBUF_X22_Y0_N30
\ZeroOut~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALU|ALT_INV_WideOr0~combout\,
	devoe => ww_devoe,
	o => \ZeroOut~output_o\);

-- Location: IOOBUF_X31_Y12_N9
\MemWriteOut~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \controller|Memwrite~1_combout\,
	devoe => ww_devoe,
	o => \MemWriteOut~output_o\);

-- Location: IOOBUF_X31_Y11_N2
\RegWriteOut~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \controller|RegWrite~0_combout\,
	devoe => ww_devoe,
	o => \RegWriteOut~output_o\);

-- Location: IOOBUF_X27_Y0_N2
\Memreadout~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \controller|MemRead~0_combout\,
	devoe => ww_devoe,
	o => \Memreadout~output_o\);

-- Location: IOOBUF_X27_Y0_N9
\MemtoRegout~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \controller|MemRead~0_combout\,
	devoe => ww_devoe,
	o => \MemtoRegout~output_o\);

-- Location: IOOBUF_X31_Y14_N9
\ALUsrcout~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \controller|Memwrite~2_combout\,
	devoe => ww_devoe,
	o => \ALUsrcout~output_o\);

-- Location: IOOBUF_X31_Y6_N16
\ALUOpout[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \controller|ALUOp[0]~1_combout\,
	devoe => ww_devoe,
	o => \ALUOpout[0]~output_o\);

-- Location: IOOBUF_X31_Y6_N23
\ALUOpout[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \controller|ALT_INV_ALUOp\(1),
	devoe => ww_devoe,
	o => \ALUOpout[1]~output_o\);

-- Location: IOIBUF_X31_Y5_N22
\ValueSelect[2]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ValueSelect(2),
	o => \ValueSelect[2]~input_o\);

-- Location: IOIBUF_X31_Y4_N15
\ValueSelect[1]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ValueSelect(1),
	o => \ValueSelect[1]~input_o\);

-- Location: IOIBUF_X31_Y13_N1
\ValueSelect[0]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ValueSelect(0),
	o => \ValueSelect[0]~input_o\);

-- Location: LCCOMB_X27_Y9_N0
\mux_out|sA~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sA~0_combout\ = (\ValueSelect[2]~input_o\) # ((\ValueSelect[1]~input_o\) # (\ValueSelect[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[2]~input_o\,
	datac => \ValueSelect[1]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|sA~0_combout\);

-- Location: IOIBUF_X0_Y6_N15
\GClock~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_GClock,
	o => \GClock~input_o\);

-- Location: CLKCTRL_G3
\GClock~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \GClock~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \GClock~inputclkctrl_outclk\);

-- Location: LCCOMB_X27_Y8_N30
\PCALU1|gen_adders:5:fa|ha2|o_result\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \PCALU1|gen_adders:5:fa|ha2|o_result~combout\ = \PC|PCreg|gen_bits:5:bit_ff|int_q~q\ $ (((\PC|PCreg|gen_bits:3:bit_ff|int_q~q\ & (\PC|PCreg|gen_bits:2:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:4:bit_ff|int_q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \PC|PCreg|gen_bits:3:bit_ff|int_q~q\,
	datab => \PC|PCreg|gen_bits:2:bit_ff|int_q~q\,
	datac => \PC|PCreg|gen_bits:5:bit_ff|int_q~q\,
	datad => \PC|PCreg|gen_bits:4:bit_ff|int_q~q\,
	combout => \PCALU1|gen_adders:5:fa|ha2|o_result~combout\);

-- Location: LCCOMB_X27_Y8_N16
\PCALU1|gen_adders:5:fa|ha2|o_carry\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \PCALU1|gen_adders:5:fa|ha2|o_carry~combout\ = (\PC|PCreg|gen_bits:3:bit_ff|int_q~q\ & (\PC|PCreg|gen_bits:2:bit_ff|int_q~q\ & (\PC|PCreg|gen_bits:5:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:4:bit_ff|int_q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \PC|PCreg|gen_bits:3:bit_ff|int_q~q\,
	datab => \PC|PCreg|gen_bits:2:bit_ff|int_q~q\,
	datac => \PC|PCreg|gen_bits:5:bit_ff|int_q~q\,
	datad => \PC|PCreg|gen_bits:4:bit_ff|int_q~q\,
	combout => \PCALU1|gen_adders:5:fa|ha2|o_carry~combout\);

-- Location: M9K_X26_Y7_N0
\instructions|u1|srom|rom_block|auto_generated|ram_block1a0\ : fiftyfivenm_ram_block
-- pragma translate_off
GENERIC MAP (
	mem_init4 => X"0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
	mem_init3 => X"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
	mem_init2 => X"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
	mem_init1 => X"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
	mem_init0 => X"00000000000000000000000000000000000000000000000000000000000000000000000000013FFF000000000000000000000000000000013FFE000000000000000000000000000000013FF500000000000000000000000000000000000B000000000000000000000000000000000004000000000000000000000000000000000003000000000000000000000000000000000004000000000000000000000000000000020820000000000000000000000000000000000003000000000000000000000000000000010025000000000000000000000000000000020822000000000000000000000000000000000001000000000000000000000000000000000000",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	init_file => "instructionMemory.mif",
	init_file_layout => "port_a",
	logical_ram_name => "Instructionrom:instructions|lpm_rom:u1|altrom:srom|altsyncram:rom_block|altsyncram_er01:auto_generated|ALTSYNCRAM",
	operation_mode => "rom",
	port_a_address_clear => "none",
	port_a_address_width => 8,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 36,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 255,
	port_a_logical_ram_depth => 256,
	port_a_logical_ram_width => 32,
	port_a_read_during_write_mode => "new_data_with_nbe_read",
	port_a_write_enable_clock => "none",
	port_b_address_width => 8,
	port_b_data_width => 36,
	ram_block_type => "M9K")
-- pragma translate_on
PORT MAP (
	portare => VCC,
	clk0 => \GClock~inputclkctrl_outclk\,
	portaaddr => \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTAADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \instructions|u1|srom|rom_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\);

-- Location: LCCOMB_X27_Y8_N18
\pcmux2|o[7]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pcmux2|o[7]~5_combout\ = (\controller|Jump~0_combout\ & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(7)))) # (!\controller|Jump~0_combout\ & (!\PC|PCreg|gen_bits:6:bit_ff|int_q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \PC|PCreg|gen_bits:6:bit_ff|int_q~q\,
	datac => \controller|Jump~0_combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(7),
	combout => \pcmux2|o[7]~5_combout\);

-- Location: LCCOMB_X27_Y8_N26
\pcmux2|o[7]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pcmux2|o[7]~6_combout\ = (\controller|Jump~0_combout\ & (((\pcmux2|o[7]~5_combout\)))) # (!\controller|Jump~0_combout\ & (\PC|PCreg|gen_bits:7:bit_ff|int_q~q\ $ (((\PCALU1|gen_adders:5:fa|ha2|o_carry~combout\ & !\pcmux2|o[7]~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \PCALU1|gen_adders:5:fa|ha2|o_carry~combout\,
	datab => \controller|Jump~0_combout\,
	datac => \PC|PCreg|gen_bits:7:bit_ff|int_q~q\,
	datad => \pcmux2|o[7]~5_combout\,
	combout => \pcmux2|o[7]~6_combout\);

-- Location: IOIBUF_X31_Y9_N15
\GReset~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_GReset,
	o => \GReset~input_o\);

-- Location: CLKCTRL_G7
\GReset~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \GReset~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \GReset~inputclkctrl_outclk\);

-- Location: FF_X27_Y8_N27
\PC|PCreg|gen_bits:7:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \pcmux2|o[7]~6_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \PC|PCreg|gen_bits:7:bit_ff|int_q~q\);

-- Location: LCCOMB_X27_Y8_N24
\pcmux2|o[6]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pcmux2|o[6]~4_combout\ = (\controller|Jump~0_combout\ & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(6))))) # (!\controller|Jump~0_combout\ & (\PCALU1|gen_adders:5:fa|ha2|o_carry~combout\ $ ((\PC|PCreg|gen_bits:6:bit_ff|int_q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \PCALU1|gen_adders:5:fa|ha2|o_carry~combout\,
	datab => \controller|Jump~0_combout\,
	datac => \PC|PCreg|gen_bits:6:bit_ff|int_q~q\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(6),
	combout => \pcmux2|o[6]~4_combout\);

-- Location: FF_X27_Y8_N25
\PC|PCreg|gen_bits:6:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \pcmux2|o[6]~4_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \PC|PCreg|gen_bits:6:bit_ff|int_q~q\);

-- Location: LCCOMB_X27_Y8_N22
\pcmux2|o[5]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pcmux2|o[5]~3_combout\ = (\controller|Jump~0_combout\ & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(5)))) # (!\controller|Jump~0_combout\ & (\PCALU1|gen_adders:5:fa|ha2|o_result~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \PCALU1|gen_adders:5:fa|ha2|o_result~combout\,
	datac => \controller|Jump~0_combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(5),
	combout => \pcmux2|o[5]~3_combout\);

-- Location: FF_X27_Y8_N23
\PC|PCreg|gen_bits:5:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \pcmux2|o[5]~3_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \PC|PCreg|gen_bits:5:bit_ff|int_q~q\);

-- Location: LCCOMB_X27_Y8_N20
\PCALU1|gen_adders:4:fa|ha2|o_result\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \PCALU1|gen_adders:4:fa|ha2|o_result~combout\ = \PC|PCreg|gen_bits:4:bit_ff|int_q~q\ $ (((\PC|PCreg|gen_bits:3:bit_ff|int_q~q\ & \PC|PCreg|gen_bits:2:bit_ff|int_q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \PC|PCreg|gen_bits:3:bit_ff|int_q~q\,
	datac => \PC|PCreg|gen_bits:2:bit_ff|int_q~q\,
	datad => \PC|PCreg|gen_bits:4:bit_ff|int_q~q\,
	combout => \PCALU1|gen_adders:4:fa|ha2|o_result~combout\);

-- Location: LCCOMB_X27_Y8_N12
\pcmux2|o[4]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pcmux2|o[4]~2_combout\ = (\controller|Jump~0_combout\ & (\instructions|u1|srom|rom_block|auto_generated|q_a\(4))) # (!\controller|Jump~0_combout\ & ((\PCALU1|gen_adders:4:fa|ha2|o_result~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \controller|Jump~0_combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(4),
	datad => \PCALU1|gen_adders:4:fa|ha2|o_result~combout\,
	combout => \pcmux2|o[4]~2_combout\);

-- Location: FF_X27_Y8_N13
\PC|PCreg|gen_bits:4:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \pcmux2|o[4]~2_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \PC|PCreg|gen_bits:4:bit_ff|int_q~q\);

-- Location: LCCOMB_X27_Y8_N14
\pcmux2|o[3]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pcmux2|o[3]~1_combout\ = (\controller|Jump~0_combout\ & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(3))))) # (!\controller|Jump~0_combout\ & (\PC|PCreg|gen_bits:2:bit_ff|int_q~q\ $ ((\PC|PCreg|gen_bits:3:bit_ff|int_q~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \PC|PCreg|gen_bits:2:bit_ff|int_q~q\,
	datab => \controller|Jump~0_combout\,
	datac => \PC|PCreg|gen_bits:3:bit_ff|int_q~q\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(3),
	combout => \pcmux2|o[3]~1_combout\);

-- Location: FF_X27_Y8_N15
\PC|PCreg|gen_bits:3:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \pcmux2|o[3]~1_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \PC|PCreg|gen_bits:3:bit_ff|int_q~q\);

-- Location: M9K_X26_Y10_N0
\instructions|u1|srom|rom_block|auto_generated|ram_block1a12\ : fiftyfivenm_ram_block
-- pragma translate_off
GENERIC MAP (
	mem_init2 => X"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
	mem_init1 => X"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
	mem_init0 => X"0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008700000000000000008B00000000000000008700000000000000004000000000000000046800000000000000046800000000000000056400000000000000000C00000000000000057000000000000000000E00000000000000000C00000000000000046C000000000000000468",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	init_file => "instructionMemory.mif",
	init_file_layout => "port_a",
	logical_ram_name => "Instructionrom:instructions|lpm_rom:u1|altrom:srom|altsyncram:rom_block|altsyncram_er01:auto_generated|ALTSYNCRAM",
	operation_mode => "rom",
	port_a_address_clear => "none",
	port_a_address_width => 8,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 18,
	port_a_first_address => 0,
	port_a_first_bit_number => 12,
	port_a_last_address => 255,
	port_a_logical_ram_depth => 256,
	port_a_logical_ram_width => 32,
	port_a_read_during_write_mode => "new_data_with_nbe_read",
	port_a_write_enable_clock => "none",
	port_b_address_width => 8,
	port_b_data_width => 18,
	ram_block_type => "M9K")
-- pragma translate_on
PORT MAP (
	portare => VCC,
	clk0 => \GClock~input_o\,
	portaaddr => \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTAADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \instructions|u1|srom|rom_block|auto_generated|ram_block1a12_PORTADATAOUT_bus\);

-- Location: LCCOMB_X27_Y10_N16
\controller|ALUOp[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|ALUOp[0]~0_combout\ = (!\instructions|u1|srom|rom_block|auto_generated|q_a\(29) & (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (!\instructions|u1|srom|rom_block|auto_generated|q_a\(26) & 
-- !\instructions|u1|srom|rom_block|auto_generated|q_a\(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(29),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(26),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(30),
	combout => \controller|ALUOp[0]~0_combout\);

-- Location: LCCOMB_X27_Y10_N26
\controller|Jump~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|Jump~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(27) & (!\instructions|u1|srom|rom_block|auto_generated|q_a\(28) & \controller|ALUOp[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(27),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(28),
	datad => \controller|ALUOp[0]~0_combout\,
	combout => \controller|Jump~0_combout\);

-- Location: LCCOMB_X27_Y8_N4
\pcmux2|o[2]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pcmux2|o[2]~0_combout\ = (\controller|Jump~0_combout\ & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(2)))) # (!\controller|Jump~0_combout\ & (!\PC|PCreg|gen_bits:2:bit_ff|int_q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \controller|Jump~0_combout\,
	datac => \PC|PCreg|gen_bits:2:bit_ff|int_q~q\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(2),
	combout => \pcmux2|o[2]~0_combout\);

-- Location: FF_X27_Y8_N5
\PC|PCreg|gen_bits:2:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \pcmux2|o[2]~0_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \PC|PCreg|gen_bits:2:bit_ff|int_q~q\);

-- Location: FF_X27_Y8_N9
\PC|PCreg|gen_bits:1:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	asdata => \instructions|u1|srom|rom_block|auto_generated|q_a\(1),
	clrn => \GReset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \controller|Jump~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \PC|PCreg|gen_bits:1:bit_ff|int_q~q\);

-- Location: FF_X27_Y8_N29
\PC|PCreg|gen_bits:0:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	asdata => \instructions|u1|srom|rom_block|auto_generated|q_a\(0),
	clrn => \GReset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \controller|Jump~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \PC|PCreg|gen_bits:0:bit_ff|int_q~q\);

-- Location: LCCOMB_X27_Y9_N26
\mux_out|sC~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sC~0_combout\ = (!\ValueSelect[2]~input_o\ & (\ValueSelect[1]~input_o\ & !\ValueSelect[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[2]~input_o\,
	datac => \ValueSelect[1]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|sC~0_combout\);

-- Location: LCCOMB_X27_Y9_N28
\mux_out|sD~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sD~0_combout\ = (!\ValueSelect[2]~input_o\ & (\ValueSelect[1]~input_o\ & \ValueSelect[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[2]~input_o\,
	datac => \ValueSelect[1]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|sD~0_combout\);

-- Location: LCCOMB_X25_Y10_N16
\controller|Memwrite~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|Memwrite~0_combout\ = (!\instructions|u1|srom|rom_block|auto_generated|q_a\(28) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(26) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(27) & 
-- !\instructions|u1|srom|rom_block|auto_generated|q_a\(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(28),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(26),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(27),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(30),
	combout => \controller|Memwrite~0_combout\);

-- Location: LCCOMB_X27_Y10_N18
\controller|Memwrite~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|Memwrite~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(29) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & \controller|Memwrite~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(29),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datad => \controller|Memwrite~0_combout\,
	combout => \controller|Memwrite~1_combout\);

-- Location: LCCOMB_X27_Y10_N12
\controller|ALUOp[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|ALUOp\(1) = (\instructions|u1|srom|rom_block|auto_generated|q_a\(28)) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(27)) # (!\controller|ALUOp[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(28),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(27),
	datad => \controller|ALUOp[0]~0_combout\,
	combout => \controller|ALUOp\(1));

-- Location: LCCOMB_X27_Y10_N6
\mux|o[2]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux|o[2]~1_combout\ = (\controller|ALUOp\(1) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(18))) # (!\controller|ALUOp\(1) & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \controller|ALUOp\(1),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(13),
	combout => \mux|o[2]~1_combout\);

-- Location: LCCOMB_X27_Y10_N4
\mux|o[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux|o[0]~0_combout\ = (\controller|ALUOp\(1) & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(16)))) # (!\controller|ALUOp\(1) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(11),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datad => \controller|ALUOp\(1),
	combout => \mux|o[0]~0_combout\);

-- Location: LCCOMB_X27_Y10_N24
\mux|o[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux|o[1]~2_combout\ = (\controller|ALUOp\(1) & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(17)))) # (!\controller|ALUOp\(1) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \controller|ALUOp\(1),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(12),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \mux|o[1]~2_combout\);

-- Location: LCCOMB_X27_Y10_N10
\regFile|Decoder0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Decoder0~0_combout\ = (\mux|o[2]~1_combout\ & (\mux|o[0]~0_combout\ & !\mux|o[1]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux|o[2]~1_combout\,
	datac => \mux|o[0]~0_combout\,
	datad => \mux|o[1]~2_combout\,
	combout => \regFile|Decoder0~0_combout\);

-- Location: CLKCTRL_G1
\regFile|Decoder0~0clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \regFile|Decoder0~0clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \regFile|Decoder0~0clkctrl_outclk\);

-- Location: LCCOMB_X23_Y10_N4
\regFile|registers[5][0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[5][0]~combout\ = (GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & ((\regFile|dff|gen_bits:0:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & (\regFile|registers[5][0]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[5][0]~combout\,
	datac => \regFile|Decoder0~0clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:0:bit_ff|int_q~q\,
	combout => \regFile|registers[5][0]~combout\);

-- Location: LCCOMB_X27_Y10_N2
\regFile|Decoder0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Decoder0~2_combout\ = (\mux|o[2]~1_combout\ & (!\mux|o[1]~2_combout\ & !\mux|o[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux|o[2]~1_combout\,
	datab => \mux|o[1]~2_combout\,
	datac => \mux|o[0]~0_combout\,
	combout => \regFile|Decoder0~2_combout\);

-- Location: CLKCTRL_G8
\regFile|Decoder0~2clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \regFile|Decoder0~2clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \regFile|Decoder0~2clkctrl_outclk\);

-- Location: LCCOMB_X23_Y11_N12
\regFile|registers[4][0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[4][0]~combout\ = (GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & ((\regFile|dff|gen_bits:0:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & (\regFile|registers[4][0]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][0]~combout\,
	datac => \regFile|Decoder0~2clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:0:bit_ff|int_q~q\,
	combout => \regFile|registers[4][0]~combout\);

-- Location: LCCOMB_X27_Y10_N30
\regFile|Decoder0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Decoder0~1_combout\ = (\mux|o[1]~2_combout\ & (!\mux|o[0]~0_combout\ & \mux|o[2]~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \mux|o[1]~2_combout\,
	datac => \mux|o[0]~0_combout\,
	datad => \mux|o[2]~1_combout\,
	combout => \regFile|Decoder0~1_combout\);

-- Location: CLKCTRL_G6
\regFile|Decoder0~1clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \regFile|Decoder0~1clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \regFile|Decoder0~1clkctrl_outclk\);

-- Location: LCCOMB_X23_Y12_N12
\regFile|registers[6][0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[6][0]~combout\ = (GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & ((\regFile|dff|gen_bits:0:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & (\regFile|registers[6][0]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][0]~combout\,
	datac => \regFile|dff|gen_bits:0:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~1clkctrl_outclk\,
	combout => \regFile|registers[6][0]~combout\);

-- Location: LCCOMB_X23_Y10_N16
\regFile|Mux7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux7~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|registers[6][0]~combout\) # (\instructions|u1|srom|rom_block|auto_generated|q_a\(21))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & 
-- (\regFile|registers[4][0]~combout\ & ((!\instructions|u1|srom|rom_block|auto_generated|q_a\(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][0]~combout\,
	datab => \regFile|registers[6][0]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	combout => \regFile|Mux7~0_combout\);

-- Location: LCCOMB_X23_Y10_N30
\regFile|Mux7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux7~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|Mux7~0_combout\ & ((\regFile|registers[7][0]~combout\))) # (!\regFile|Mux7~0_combout\ & (\regFile|registers[5][0]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\regFile|Mux7~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datab => \regFile|registers[5][0]~combout\,
	datac => \regFile|registers[7][0]~combout\,
	datad => \regFile|Mux7~0_combout\,
	combout => \regFile|Mux7~1_combout\);

-- Location: LCCOMB_X27_Y10_N28
\regFile|Decoder0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Decoder0~7_combout\ = (!\mux|o[2]~1_combout\ & (\mux|o[1]~2_combout\ & \mux|o[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux|o[2]~1_combout\,
	datab => \mux|o[1]~2_combout\,
	datac => \mux|o[0]~0_combout\,
	combout => \regFile|Decoder0~7_combout\);

-- Location: CLKCTRL_G9
\regFile|Decoder0~7clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \regFile|Decoder0~7clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \regFile|Decoder0~7clkctrl_outclk\);

-- Location: LCCOMB_X23_Y11_N30
\regFile|registers[3][0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[3][0]~combout\ = (GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & ((\regFile|dff|gen_bits:0:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & (\regFile|registers[3][0]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][0]~combout\,
	datac => \regFile|dff|gen_bits:0:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~7clkctrl_outclk\,
	combout => \regFile|registers[3][0]~combout\);

-- Location: LCCOMB_X27_Y10_N8
\regFile|Decoder0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Decoder0~4_combout\ = (!\mux|o[0]~0_combout\ & (\mux|o[1]~2_combout\ & !\mux|o[2]~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \mux|o[0]~0_combout\,
	datac => \mux|o[1]~2_combout\,
	datad => \mux|o[2]~1_combout\,
	combout => \regFile|Decoder0~4_combout\);

-- Location: CLKCTRL_G2
\regFile|Decoder0~4clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \regFile|Decoder0~4clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \regFile|Decoder0~4clkctrl_outclk\);

-- Location: LCCOMB_X22_Y13_N4
\regFile|registers[2][0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[2][0]~combout\ = (GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & (\regFile|dff|gen_bits:0:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & ((\regFile|registers[2][0]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:0:bit_ff|int_q~q\,
	datac => \regFile|registers[2][0]~combout\,
	datad => \regFile|Decoder0~4clkctrl_outclk\,
	combout => \regFile|registers[2][0]~combout\);

-- Location: LCCOMB_X28_Y10_N4
\regFile|Decoder0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Decoder0~5_combout\ = (!\mux|o[1]~2_combout\ & (!\mux|o[2]~1_combout\ & \mux|o[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \mux|o[1]~2_combout\,
	datac => \mux|o[2]~1_combout\,
	datad => \mux|o[0]~0_combout\,
	combout => \regFile|Decoder0~5_combout\);

-- Location: CLKCTRL_G5
\regFile|Decoder0~5clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \regFile|Decoder0~5clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \regFile|Decoder0~5clkctrl_outclk\);

-- Location: LCCOMB_X23_Y10_N20
\regFile|registers[1][0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[1][0]~combout\ = (GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & ((\regFile|dff|gen_bits:0:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & (\regFile|registers[1][0]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[1][0]~combout\,
	datac => \regFile|dff|gen_bits:0:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~5clkctrl_outclk\,
	combout => \regFile|registers[1][0]~combout\);

-- Location: LCCOMB_X27_Y10_N22
\regFile|Decoder0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Decoder0~6_combout\ = (!\mux|o[2]~1_combout\ & (!\mux|o[1]~2_combout\ & !\mux|o[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux|o[2]~1_combout\,
	datab => \mux|o[1]~2_combout\,
	datac => \mux|o[0]~0_combout\,
	combout => \regFile|Decoder0~6_combout\);

-- Location: CLKCTRL_G4
\regFile|Decoder0~6clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \regFile|Decoder0~6clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \regFile|Decoder0~6clkctrl_outclk\);

-- Location: LCCOMB_X22_Y10_N8
\regFile|registers[0][0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[0][0]~combout\ = (GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & (\regFile|dff|gen_bits:0:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & ((\regFile|registers[0][0]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:0:bit_ff|int_q~q\,
	datac => \regFile|registers[0][0]~combout\,
	datad => \regFile|Decoder0~6clkctrl_outclk\,
	combout => \regFile|registers[0][0]~combout\);

-- Location: LCCOMB_X23_Y10_N12
\regFile|Mux7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux7~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|registers[1][0]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- (((!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & \regFile|registers[0][0]~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datab => \regFile|registers[1][0]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \regFile|registers[0][0]~combout\,
	combout => \regFile|Mux7~2_combout\);

-- Location: LCCOMB_X23_Y10_N6
\regFile|Mux7~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux7~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|Mux7~2_combout\ & (\regFile|registers[3][0]~combout\)) # (!\regFile|Mux7~2_combout\ & ((\regFile|registers[2][0]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|Mux7~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][0]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datac => \regFile|registers[2][0]~combout\,
	datad => \regFile|Mux7~2_combout\,
	combout => \regFile|Mux7~3_combout\);

-- Location: LCCOMB_X23_Y10_N24
\regFile|Mux7~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux7~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux7~1_combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux7~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datac => \regFile|Mux7~1_combout\,
	datad => \regFile|Mux7~3_combout\,
	combout => \regFile|Mux7~4_combout\);

-- Location: LCCOMB_X27_Y10_N14
\ALUcont|operation~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALUcont|operation~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(2)) # ((!\instructions|u1|srom|rom_block|auto_generated|q_a\(28) & (!\instructions|u1|srom|rom_block|auto_generated|q_a\(27) & \controller|ALUOp[0]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(28),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(27),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(2),
	datad => \controller|ALUOp[0]~0_combout\,
	combout => \ALUcont|operation~1_combout\);

-- Location: LCCOMB_X27_Y9_N24
\ALUcont|operation[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALUcont|operation[0]~0_combout\ = (!\controller|ALUOp\(1) & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(0)) # (\instructions|u1|srom|rom_block|auto_generated|q_a\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(0),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(3),
	datad => \controller|ALUOp\(1),
	combout => \ALUcont|operation[0]~0_combout\);

-- Location: LCCOMB_X23_Y10_N26
\muxz|o[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxz|o[0]~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & ((\controller|Memwrite~0_combout\ & (\instructions|u1|srom|rom_block|auto_generated|q_a\(0))) # (!\controller|Memwrite~0_combout\ & ((\regFile|Mux15~4_combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (((\regFile|Mux15~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(0),
	datac => \controller|Memwrite~0_combout\,
	datad => \regFile|Mux15~4_combout\,
	combout => \muxz|o[0]~0_combout\);

-- Location: LCCOMB_X27_Y10_N20
\ALUcont|operation[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALUcont|operation\(2) = (!\instructions|u1|srom|rom_block|auto_generated|q_a\(27) & (\controller|ALUOp[0]~0_combout\ & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(28)) # (\instructions|u1|srom|rom_block|auto_generated|q_a\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(28),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(27),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(1),
	datad => \controller|ALUOp[0]~0_combout\,
	combout => \ALUcont|operation\(2));

-- Location: LCCOMB_X27_Y9_N30
\ALU|mux8|o~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~0_combout\ = (!\ALUcont|operation\(2) & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(2)) # (!\controller|ALUOp\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(2),
	datab => \controller|ALUOp\(1),
	datac => \ALUcont|operation\(2),
	combout => \ALU|mux8|o~0_combout\);

-- Location: LCCOMB_X25_Y8_N8
\ALU|mux8|o~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~1_combout\ = (\ALU|mux8|o~0_combout\ & ((\ALUcont|operation[0]~0_combout\ & ((\regFile|Mux7~4_combout\) # (\muxz|o[0]~0_combout\))) # (!\ALUcont|operation[0]~0_combout\ & (\regFile|Mux7~4_combout\ & \muxz|o[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALUcont|operation[0]~0_combout\,
	datab => \regFile|Mux7~4_combout\,
	datac => \muxz|o[0]~0_combout\,
	datad => \ALU|mux8|o~0_combout\,
	combout => \ALU|mux8|o~1_combout\);

-- Location: LCCOMB_X29_Y10_N30
\controller|MemRead~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|MemRead~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (\controller|Memwrite~0_combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datab => \controller|Memwrite~0_combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(29),
	combout => \controller|MemRead~0_combout\);

-- Location: LCCOMB_X24_Y7_N6
\regFile|registers[3][3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[3][3]~combout\ = (GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & ((\regFile|dff|gen_bits:3:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & (\regFile|registers[3][3]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][3]~combout\,
	datac => \regFile|dff|gen_bits:3:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~7clkctrl_outclk\,
	combout => \regFile|registers[3][3]~combout\);

-- Location: LCCOMB_X23_Y7_N12
\regFile|registers[1][3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[1][3]~combout\ = (GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & (\regFile|dff|gen_bits:3:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & ((\regFile|registers[1][3]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:3:bit_ff|int_q~q\,
	datac => \regFile|registers[1][3]~combout\,
	datad => \regFile|Decoder0~5clkctrl_outclk\,
	combout => \regFile|registers[1][3]~combout\);

-- Location: LCCOMB_X24_Y7_N8
\regFile|registers[0][3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[0][3]~combout\ = (GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & ((\regFile|dff|gen_bits:3:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & (\regFile|registers[0][3]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[0][3]~combout\,
	datac => \regFile|dff|gen_bits:3:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~6clkctrl_outclk\,
	combout => \regFile|registers[0][3]~combout\);

-- Location: LCCOMB_X24_Y7_N24
\regFile|Mux12~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux12~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(16))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (\regFile|registers[1][3]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|registers[0][3]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][3]~combout\,
	datab => \regFile|registers[0][3]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	combout => \regFile|Mux12~2_combout\);

-- Location: LCCOMB_X24_Y7_N26
\regFile|Mux12~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux12~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|Mux12~2_combout\ & (\regFile|registers[3][3]~combout\)) # (!\regFile|Mux12~2_combout\ & ((\regFile|registers[2][3]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|Mux12~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][3]~combout\,
	datab => \regFile|registers[2][3]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datad => \regFile|Mux12~2_combout\,
	combout => \regFile|Mux12~3_combout\);

-- Location: LCCOMB_X24_Y7_N14
\regFile|registers[5][3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[5][3]~combout\ = (GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & ((\regFile|dff|gen_bits:3:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & (\regFile|registers[5][3]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[5][3]~combout\,
	datac => \regFile|Decoder0~0clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:3:bit_ff|int_q~q\,
	combout => \regFile|registers[5][3]~combout\);

-- Location: LCCOMB_X27_Y10_N0
\regFile|Decoder0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Decoder0~3_combout\ = (\mux|o[2]~1_combout\ & (\mux|o[1]~2_combout\ & \mux|o[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux|o[2]~1_combout\,
	datac => \mux|o[1]~2_combout\,
	datad => \mux|o[0]~0_combout\,
	combout => \regFile|Decoder0~3_combout\);

-- Location: CLKCTRL_G0
\regFile|Decoder0~3clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \regFile|Decoder0~3clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \regFile|Decoder0~3clkctrl_outclk\);

-- Location: LCCOMB_X24_Y6_N26
\regFile|registers[7][3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[7][3]~combout\ = (GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & (\regFile|dff|gen_bits:3:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & ((\regFile|registers[7][3]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:3:bit_ff|int_q~q\,
	datac => \regFile|registers[7][3]~combout\,
	datad => \regFile|Decoder0~3clkctrl_outclk\,
	combout => \regFile|registers[7][3]~combout\);

-- Location: LCCOMB_X23_Y6_N28
\regFile|registers[6][3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[6][3]~combout\ = (GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & ((\regFile|dff|gen_bits:3:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & (\regFile|registers[6][3]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[6][3]~combout\,
	datac => \regFile|dff|gen_bits:3:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~1clkctrl_outclk\,
	combout => \regFile|registers[6][3]~combout\);

-- Location: LCCOMB_X24_Y6_N12
\regFile|registers[4][3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[4][3]~combout\ = (GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & ((\regFile|dff|gen_bits:3:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & (\regFile|registers[4][3]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][3]~combout\,
	datac => \regFile|Decoder0~2clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:3:bit_ff|int_q~q\,
	combout => \regFile|registers[4][3]~combout\);

-- Location: LCCOMB_X24_Y7_N28
\regFile|Mux12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux12~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|registers[6][3]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(16))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & 
-- (((\regFile|registers[4][3]~combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][3]~combout\,
	datab => \regFile|registers[4][3]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	combout => \regFile|Mux12~0_combout\);

-- Location: LCCOMB_X24_Y7_N2
\regFile|Mux12~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux12~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|Mux12~0_combout\ & ((\regFile|registers[7][3]~combout\))) # (!\regFile|Mux12~0_combout\ & (\regFile|registers[5][3]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|Mux12~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datab => \regFile|registers[5][3]~combout\,
	datac => \regFile|registers[7][3]~combout\,
	datad => \regFile|Mux12~0_combout\,
	combout => \regFile|Mux12~1_combout\);

-- Location: LCCOMB_X24_Y7_N20
\regFile|Mux12~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux12~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & ((\regFile|Mux12~1_combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & (\regFile|Mux12~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datac => \regFile|Mux12~3_combout\,
	datad => \regFile|Mux12~1_combout\,
	combout => \regFile|Mux12~4_combout\);

-- Location: LCCOMB_X24_Y7_N30
\muxz|o[3]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxz|o[3]~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & ((\controller|Memwrite~0_combout\ & (\instructions|u1|srom|rom_block|auto_generated|q_a\(3))) # (!\controller|Memwrite~0_combout\ & ((\regFile|Mux12~4_combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (((\regFile|Mux12~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(3),
	datac => \controller|Memwrite~0_combout\,
	datad => \regFile|Mux12~4_combout\,
	combout => \muxz|o[3]~3_combout\);

-- Location: LCCOMB_X27_Y9_N6
\ALU|mux8|o~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~7_combout\ = (\ALU|mux8|o~0_combout\ & ((\ALUcont|operation[0]~0_combout\ & ((\muxz|o[3]~3_combout\) # (\regFile|Mux4~4_combout\))) # (!\ALUcont|operation[0]~0_combout\ & (\muxz|o[3]~3_combout\ & \regFile|Mux4~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~0_combout\,
	datab => \ALUcont|operation[0]~0_combout\,
	datac => \muxz|o[3]~3_combout\,
	datad => \regFile|Mux4~4_combout\,
	combout => \ALU|mux8|o~7_combout\);

-- Location: LCCOMB_X25_Y6_N0
\regFile|registers[7][1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[7][1]~combout\ = (GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & ((\regFile|dff|gen_bits:1:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & (\regFile|registers[7][1]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[7][1]~combout\,
	datac => \regFile|dff|gen_bits:1:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~3clkctrl_outclk\,
	combout => \regFile|registers[7][1]~combout\);

-- Location: LCCOMB_X25_Y8_N12
\regFile|registers[4][1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[4][1]~combout\ = (GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & ((\regFile|dff|gen_bits:1:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & (\regFile|registers[4][1]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][1]~combout\,
	datac => \regFile|dff|gen_bits:1:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~2clkctrl_outclk\,
	combout => \regFile|registers[4][1]~combout\);

-- Location: LCCOMB_X25_Y7_N22
\regFile|Mux14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux14~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(17))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (\regFile|registers[6][1]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|registers[4][1]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][1]~combout\,
	datab => \regFile|registers[4][1]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \regFile|Mux14~0_combout\);

-- Location: LCCOMB_X25_Y8_N20
\regFile|registers[5][1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[5][1]~combout\ = (GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & (\regFile|dff|gen_bits:1:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & ((\regFile|registers[5][1]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:1:bit_ff|int_q~q\,
	datac => \regFile|Decoder0~0clkctrl_outclk\,
	datad => \regFile|registers[5][1]~combout\,
	combout => \regFile|registers[5][1]~combout\);

-- Location: LCCOMB_X25_Y7_N8
\regFile|Mux14~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux14~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|Mux14~0_combout\ & (\regFile|registers[7][1]~combout\)) # (!\regFile|Mux14~0_combout\ & ((\regFile|registers[5][1]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|Mux14~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datab => \regFile|registers[7][1]~combout\,
	datac => \regFile|Mux14~0_combout\,
	datad => \regFile|registers[5][1]~combout\,
	combout => \regFile|Mux14~1_combout\);

-- Location: LCCOMB_X25_Y7_N30
\regFile|registers[3][1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[3][1]~combout\ = (GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & ((\regFile|dff|gen_bits:1:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & (\regFile|registers[3][1]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][1]~combout\,
	datac => \regFile|Decoder0~7clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:1:bit_ff|int_q~q\,
	combout => \regFile|registers[3][1]~combout\);

-- Location: LCCOMB_X25_Y6_N26
\regFile|registers[2][1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[2][1]~combout\ = (GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & (\regFile|dff|gen_bits:1:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & ((\regFile|registers[2][1]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:1:bit_ff|int_q~q\,
	datac => \regFile|registers[2][1]~combout\,
	datad => \regFile|Decoder0~4clkctrl_outclk\,
	combout => \regFile|registers[2][1]~combout\);

-- Location: LCCOMB_X25_Y7_N2
\regFile|registers[1][1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[1][1]~combout\ = (GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & ((\regFile|dff|gen_bits:1:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & (\regFile|registers[1][1]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[1][1]~combout\,
	datac => \regFile|dff|gen_bits:1:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~5clkctrl_outclk\,
	combout => \regFile|registers[1][1]~combout\);

-- Location: LCCOMB_X25_Y7_N4
\regFile|registers[0][1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[0][1]~combout\ = (GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & ((\regFile|dff|gen_bits:1:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & (\regFile|registers[0][1]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[0][1]~combout\,
	datac => \regFile|dff|gen_bits:1:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~6clkctrl_outclk\,
	combout => \regFile|registers[0][1]~combout\);

-- Location: LCCOMB_X25_Y7_N18
\regFile|Mux14~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux14~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(16))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (\regFile|registers[1][1]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|registers[0][1]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][1]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datac => \regFile|registers[0][1]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	combout => \regFile|Mux14~2_combout\);

-- Location: LCCOMB_X25_Y7_N12
\regFile|Mux14~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux14~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|Mux14~2_combout\ & (\regFile|registers[3][1]~combout\)) # (!\regFile|Mux14~2_combout\ & ((\regFile|registers[2][1]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|Mux14~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][1]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datac => \regFile|registers[2][1]~combout\,
	datad => \regFile|Mux14~2_combout\,
	combout => \regFile|Mux14~3_combout\);

-- Location: LCCOMB_X25_Y7_N6
\regFile|Mux14~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux14~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & (\regFile|Mux14~1_combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & ((\regFile|Mux14~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datac => \regFile|Mux14~1_combout\,
	datad => \regFile|Mux14~3_combout\,
	combout => \regFile|Mux14~4_combout\);

-- Location: LCCOMB_X25_Y7_N20
\muxz|o[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxz|o[1]~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & ((\controller|Memwrite~0_combout\ & (\instructions|u1|srom|rom_block|auto_generated|q_a\(1))) # (!\controller|Memwrite~0_combout\ & ((\regFile|Mux14~4_combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (((\regFile|Mux14~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(1),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datac => \controller|Memwrite~0_combout\,
	datad => \regFile|Mux14~4_combout\,
	combout => \muxz|o[1]~1_combout\);

-- Location: LCCOMB_X24_Y11_N12
\ALU|adder_sub|Add0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~0_combout\ = \muxz|o[0]~0_combout\ $ (\ALUcont|operation\(2) $ (VCC))
-- \ALU|adder_sub|Add0~1\ = CARRY(\muxz|o[0]~0_combout\ $ (\ALUcont|operation\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[0]~0_combout\,
	datab => \ALUcont|operation\(2),
	datad => VCC,
	combout => \ALU|adder_sub|Add0~0_combout\,
	cout => \ALU|adder_sub|Add0~1\);

-- Location: LCCOMB_X24_Y11_N14
\ALU|adder_sub|Add0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~3_combout\ = (\ALU|adder_sub|Add0~1\ & (\muxz|o[1]~1_combout\ $ ((!\ALUcont|operation\(2))))) # (!\ALU|adder_sub|Add0~1\ & ((\muxz|o[1]~1_combout\ $ (\ALUcont|operation\(2))) # (GND)))
-- \ALU|adder_sub|Add0~4\ = CARRY((\muxz|o[1]~1_combout\ $ (!\ALUcont|operation\(2))) # (!\ALU|adder_sub|Add0~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[1]~1_combout\,
	datab => \ALUcont|operation\(2),
	datad => VCC,
	cin => \ALU|adder_sub|Add0~1\,
	combout => \ALU|adder_sub|Add0~3_combout\,
	cout => \ALU|adder_sub|Add0~4\);

-- Location: LCCOMB_X24_Y11_N16
\ALU|adder_sub|Add0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~6_combout\ = (\ALU|adder_sub|Add0~4\ & ((\muxz|o[2]~2_combout\ $ (\ALUcont|operation\(2))))) # (!\ALU|adder_sub|Add0~4\ & (\muxz|o[2]~2_combout\ $ (\ALUcont|operation\(2) $ (VCC))))
-- \ALU|adder_sub|Add0~7\ = CARRY((!\ALU|adder_sub|Add0~4\ & (\muxz|o[2]~2_combout\ $ (\ALUcont|operation\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[2]~2_combout\,
	datab => \ALUcont|operation\(2),
	datad => VCC,
	cin => \ALU|adder_sub|Add0~4\,
	combout => \ALU|adder_sub|Add0~6_combout\,
	cout => \ALU|adder_sub|Add0~7\);

-- Location: LCCOMB_X24_Y11_N18
\ALU|adder_sub|Add0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~9_combout\ = (\ALU|adder_sub|Add0~7\ & (\muxz|o[3]~3_combout\ $ ((!\ALUcont|operation\(2))))) # (!\ALU|adder_sub|Add0~7\ & ((\muxz|o[3]~3_combout\ $ (\ALUcont|operation\(2))) # (GND)))
-- \ALU|adder_sub|Add0~10\ = CARRY((\muxz|o[3]~3_combout\ $ (!\ALUcont|operation\(2))) # (!\ALU|adder_sub|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[3]~3_combout\,
	datab => \ALUcont|operation\(2),
	datad => VCC,
	cin => \ALU|adder_sub|Add0~7\,
	combout => \ALU|adder_sub|Add0~9_combout\,
	cout => \ALU|adder_sub|Add0~10\);

-- Location: LCCOMB_X23_Y9_N16
\ALU|adder_sub|gen_adders:3:fa|ha2|o_result~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:3:fa|ha2|o_result~0_combout\ = \regFile|Mux4~4_combout\ $ (((\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~9_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[3]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[3]~3_combout\,
	datab => \regFile|Mux4~4_combout\,
	datac => \ALU|adder_sub|int_b~0_combout\,
	datad => \ALU|adder_sub|Add0~9_combout\,
	combout => \ALU|adder_sub|gen_adders:3:fa|ha2|o_result~0_combout\);

-- Location: LCCOMB_X25_Y10_N12
\regFile|registers[7][2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[7][2]~combout\ = (GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & ((\regFile|dff|gen_bits:2:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & (\regFile|registers[7][2]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[7][2]~combout\,
	datac => \regFile|dff|gen_bits:2:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~3clkctrl_outclk\,
	combout => \regFile|registers[7][2]~combout\);

-- Location: LCCOMB_X25_Y11_N30
\regFile|registers[5][2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[5][2]~combout\ = (GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & ((\regFile|dff|gen_bits:2:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & (\regFile|registers[5][2]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[5][2]~combout\,
	datac => \regFile|dff|gen_bits:2:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~0clkctrl_outclk\,
	combout => \regFile|registers[5][2]~combout\);

-- Location: LCCOMB_X27_Y11_N4
\regFile|registers[4][2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[4][2]~combout\ = (GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & ((\regFile|dff|gen_bits:2:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & (\regFile|registers[4][2]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Decoder0~2clkctrl_outclk\,
	datab => \regFile|registers[4][2]~combout\,
	datac => \regFile|dff|gen_bits:2:bit_ff|int_q~q\,
	combout => \regFile|registers[4][2]~combout\);

-- Location: LCCOMB_X24_Y12_N8
\regFile|registers[6][2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[6][2]~combout\ = (GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & (\regFile|dff|gen_bits:2:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & ((\regFile|registers[6][2]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:2:bit_ff|int_q~q\,
	datac => \regFile|registers[6][2]~combout\,
	datad => \regFile|Decoder0~1clkctrl_outclk\,
	combout => \regFile|registers[6][2]~combout\);

-- Location: LCCOMB_X25_Y10_N10
\regFile|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux5~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|registers[6][2]~combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (\regFile|registers[4][2]~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][2]~combout\,
	datab => \regFile|registers[6][2]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux5~0_combout\);

-- Location: LCCOMB_X25_Y10_N28
\regFile|Mux5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux5~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|Mux5~0_combout\ & (\regFile|registers[7][2]~combout\)) # (!\regFile|Mux5~0_combout\ & ((\regFile|registers[5][2]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\regFile|Mux5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[7][2]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datac => \regFile|registers[5][2]~combout\,
	datad => \regFile|Mux5~0_combout\,
	combout => \regFile|Mux5~1_combout\);

-- Location: LCCOMB_X24_Y13_N16
\regFile|registers[2][2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[2][2]~combout\ = (GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & ((\regFile|dff|gen_bits:2:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & (\regFile|registers[2][2]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[2][2]~combout\,
	datac => \regFile|dff|gen_bits:2:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~4clkctrl_outclk\,
	combout => \regFile|registers[2][2]~combout\);

-- Location: LCCOMB_X24_Y10_N14
\regFile|registers[1][2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[1][2]~combout\ = (GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & (\regFile|dff|gen_bits:2:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & ((\regFile|registers[1][2]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:2:bit_ff|int_q~q\,
	datac => \regFile|registers[1][2]~combout\,
	datad => \regFile|Decoder0~5clkctrl_outclk\,
	combout => \regFile|registers[1][2]~combout\);

-- Location: LCCOMB_X25_Y10_N22
\regFile|registers[0][2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[0][2]~combout\ = (GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & ((\regFile|dff|gen_bits:2:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & (\regFile|registers[0][2]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[0][2]~combout\,
	datac => \regFile|dff|gen_bits:2:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~6clkctrl_outclk\,
	combout => \regFile|registers[0][2]~combout\);

-- Location: LCCOMB_X25_Y10_N14
\regFile|Mux5~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux5~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|registers[1][2]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- (((\regFile|registers[0][2]~combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][2]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datac => \regFile|registers[0][2]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux5~2_combout\);

-- Location: LCCOMB_X25_Y10_N20
\regFile|Mux5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux5~3_combout\ = (\regFile|Mux5~2_combout\ & (((\regFile|registers[3][2]~combout\) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\regFile|Mux5~2_combout\ & (\regFile|registers[2][2]~combout\ & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[2][2]~combout\,
	datab => \regFile|registers[3][2]~combout\,
	datac => \regFile|Mux5~2_combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux5~3_combout\);

-- Location: LCCOMB_X25_Y9_N28
\regFile|Mux5~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux5~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux5~1_combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux5~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datac => \regFile|Mux5~1_combout\,
	datad => \regFile|Mux5~3_combout\,
	combout => \regFile|Mux5~4_combout\);

-- Location: LCCOMB_X24_Y9_N6
\ALU|adder_sub|Add0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~5_combout\ = (\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~3_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[1]~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \muxz|o[1]~1_combout\,
	datac => \ALU|adder_sub|int_b~0_combout\,
	datad => \ALU|adder_sub|Add0~3_combout\,
	combout => \ALU|adder_sub|Add0~5_combout\);

-- Location: LCCOMB_X24_Y9_N18
\ALU|adder_sub|gen_adders:1:fa|o_carry~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\ = (\regFile|Mux6~4_combout\ & ((\ALU|adder_sub|Add0~5_combout\) # ((\regFile|Mux7~4_combout\ & \ALU|adder_sub|Add0~2_combout\)))) # (!\regFile|Mux6~4_combout\ & (\regFile|Mux7~4_combout\ & 
-- (\ALU|adder_sub|Add0~2_combout\ & \ALU|adder_sub|Add0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux7~4_combout\,
	datab => \ALU|adder_sub|Add0~2_combout\,
	datac => \regFile|Mux6~4_combout\,
	datad => \ALU|adder_sub|Add0~5_combout\,
	combout => \ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\);

-- Location: LCCOMB_X24_Y9_N4
\ALU|adder_sub|Add0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~8_combout\ = (\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~6_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[2]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[2]~2_combout\,
	datab => \ALU|adder_sub|int_b~0_combout\,
	datac => \ALU|adder_sub|Add0~6_combout\,
	combout => \ALU|adder_sub|Add0~8_combout\);

-- Location: LCCOMB_X24_Y9_N24
\ALU|adder_sub|gen_adders:2:fa|o_carry~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:2:fa|o_carry~0_combout\ = (\regFile|Mux5~4_combout\ & ((\ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\) # (\ALU|adder_sub|Add0~8_combout\))) # (!\regFile|Mux5~4_combout\ & (\ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\ & 
-- \ALU|adder_sub|Add0~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|Mux5~4_combout\,
	datac => \ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\,
	datad => \ALU|adder_sub|Add0~8_combout\,
	combout => \ALU|adder_sub|gen_adders:2:fa|o_carry~0_combout\);

-- Location: LCCOMB_X24_Y9_N14
\ALU|mux8|o~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~8_combout\ = (\ALU|mux8|o~7_combout\) # ((!\ALUcont|operation~1_combout\ & (\ALU|adder_sub|gen_adders:3:fa|ha2|o_result~0_combout\ $ (\ALU|adder_sub|gen_adders:2:fa|o_carry~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~7_combout\,
	datab => \ALUcont|operation~1_combout\,
	datac => \ALU|adder_sub|gen_adders:3:fa|ha2|o_result~0_combout\,
	datad => \ALU|adder_sub|gen_adders:2:fa|o_carry~0_combout\,
	combout => \ALU|mux8|o~8_combout\);

-- Location: LCCOMB_X23_Y9_N10
\regFile|registers[2][4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[2][4]~combout\ = (GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & (\regFile|dff|gen_bits:4:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & ((\regFile|registers[2][4]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:4:bit_ff|int_q~q\,
	datac => \regFile|Decoder0~4clkctrl_outclk\,
	datad => \regFile|registers[2][4]~combout\,
	combout => \regFile|registers[2][4]~combout\);

-- Location: LCCOMB_X23_Y11_N28
\regFile|registers[3][4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[3][4]~combout\ = (GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & ((\regFile|dff|gen_bits:4:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & (\regFile|registers[3][4]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[3][4]~combout\,
	datac => \regFile|dff|gen_bits:4:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~7clkctrl_outclk\,
	combout => \regFile|registers[3][4]~combout\);

-- Location: LCCOMB_X23_Y9_N6
\regFile|registers[0][4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[0][4]~combout\ = (GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & ((\regFile|dff|gen_bits:4:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & (\regFile|registers[0][4]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[0][4]~combout\,
	datab => \regFile|dff|gen_bits:4:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~6clkctrl_outclk\,
	combout => \regFile|registers[0][4]~combout\);

-- Location: LCCOMB_X23_Y9_N8
\regFile|registers[1][4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[1][4]~combout\ = (GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & (\regFile|dff|gen_bits:4:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & ((\regFile|registers[1][4]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:4:bit_ff|int_q~q\,
	datac => \regFile|registers[1][4]~combout\,
	datad => \regFile|Decoder0~5clkctrl_outclk\,
	combout => \regFile|registers[1][4]~combout\);

-- Location: LCCOMB_X23_Y9_N2
\regFile|Mux11~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux11~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|registers[1][4]~combout\) # (\instructions|u1|srom|rom_block|auto_generated|q_a\(17))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & 
-- (\regFile|registers[0][4]~combout\ & ((!\instructions|u1|srom|rom_block|auto_generated|q_a\(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[0][4]~combout\,
	datab => \regFile|registers[1][4]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \regFile|Mux11~2_combout\);

-- Location: LCCOMB_X23_Y9_N4
\regFile|Mux11~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux11~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|Mux11~2_combout\ & ((\regFile|registers[3][4]~combout\))) # (!\regFile|Mux11~2_combout\ & (\regFile|registers[2][4]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|Mux11~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[2][4]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datac => \regFile|registers[3][4]~combout\,
	datad => \regFile|Mux11~2_combout\,
	combout => \regFile|Mux11~3_combout\);

-- Location: LCCOMB_X24_Y11_N0
\regFile|registers[7][4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[7][4]~combout\ = (GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & (\regFile|dff|gen_bits:4:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & ((\regFile|registers[7][4]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Decoder0~3clkctrl_outclk\,
	datac => \regFile|dff|gen_bits:4:bit_ff|int_q~q\,
	datad => \regFile|registers[7][4]~combout\,
	combout => \regFile|registers[7][4]~combout\);

-- Location: LCCOMB_X24_Y7_N4
\regFile|registers[5][4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[5][4]~combout\ = (GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & (\regFile|dff|gen_bits:4:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & ((\regFile|registers[5][4]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|Decoder0~0clkctrl_outclk\,
	datac => \regFile|dff|gen_bits:4:bit_ff|int_q~q\,
	datad => \regFile|registers[5][4]~combout\,
	combout => \regFile|registers[5][4]~combout\);

-- Location: LCCOMB_X23_Y11_N22
\regFile|registers[4][4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[4][4]~combout\ = (GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & (\regFile|dff|gen_bits:4:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & ((\regFile|registers[4][4]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:4:bit_ff|int_q~q\,
	datac => \regFile|Decoder0~2clkctrl_outclk\,
	datad => \regFile|registers[4][4]~combout\,
	combout => \regFile|registers[4][4]~combout\);

-- Location: LCCOMB_X24_Y11_N10
\regFile|Mux11~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux11~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(17))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (\regFile|registers[6][4]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|registers[4][4]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][4]~combout\,
	datab => \regFile|registers[4][4]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \regFile|Mux11~0_combout\);

-- Location: LCCOMB_X24_Y11_N8
\regFile|Mux11~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux11~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|Mux11~0_combout\ & (\regFile|registers[7][4]~combout\)) # (!\regFile|Mux11~0_combout\ & ((\regFile|registers[5][4]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|Mux11~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datab => \regFile|registers[7][4]~combout\,
	datac => \regFile|registers[5][4]~combout\,
	datad => \regFile|Mux11~0_combout\,
	combout => \regFile|Mux11~1_combout\);

-- Location: LCCOMB_X23_Y9_N18
\regFile|Mux11~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux11~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & ((\regFile|Mux11~1_combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & (\regFile|Mux11~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datac => \regFile|Mux11~3_combout\,
	datad => \regFile|Mux11~1_combout\,
	combout => \regFile|Mux11~4_combout\);

-- Location: LCCOMB_X25_Y9_N20
\regFile|registers[2][7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[2][7]~combout\ = (GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & (\regFile|dff|gen_bits:7:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & ((\regFile|registers[2][7]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:7:bit_ff|int_q~q\,
	datac => \regFile|Decoder0~4clkctrl_outclk\,
	datad => \regFile|registers[2][7]~combout\,
	combout => \regFile|registers[2][7]~combout\);

-- Location: LCCOMB_X25_Y9_N30
\regFile|registers[0][7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[0][7]~combout\ = (GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & (\regFile|dff|gen_bits:7:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & ((\regFile|registers[0][7]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:7:bit_ff|int_q~q\,
	datac => \regFile|registers[0][7]~combout\,
	datad => \regFile|Decoder0~6clkctrl_outclk\,
	combout => \regFile|registers[0][7]~combout\);

-- Location: LCCOMB_X24_Y8_N4
\regFile|registers[1][7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[1][7]~combout\ = (GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & ((\regFile|dff|gen_bits:7:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & (\regFile|registers[1][7]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[1][7]~combout\,
	datac => \regFile|dff|gen_bits:7:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~5clkctrl_outclk\,
	combout => \regFile|registers[1][7]~combout\);

-- Location: LCCOMB_X24_Y8_N16
\regFile|Mux8~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux8~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(16))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|registers[1][7]~combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (\regFile|registers[0][7]~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[0][7]~combout\,
	datab => \regFile|registers[1][7]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	combout => \regFile|Mux8~2_combout\);

-- Location: LCCOMB_X24_Y8_N30
\regFile|Mux8~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux8~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|Mux8~2_combout\ & ((\regFile|registers[3][7]~combout\))) # (!\regFile|Mux8~2_combout\ & (\regFile|registers[2][7]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|Mux8~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[2][7]~combout\,
	datab => \regFile|registers[3][7]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datad => \regFile|Mux8~2_combout\,
	combout => \regFile|Mux8~3_combout\);

-- Location: LCCOMB_X24_Y11_N6
\regFile|registers[5][7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[5][7]~combout\ = (GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & (\regFile|dff|gen_bits:7:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & ((\regFile|registers[5][7]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:7:bit_ff|int_q~q\,
	datac => \regFile|registers[5][7]~combout\,
	datad => \regFile|Decoder0~0clkctrl_outclk\,
	combout => \regFile|registers[5][7]~combout\);

-- Location: LCCOMB_X24_Y11_N4
\regFile|registers[7][7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[7][7]~combout\ = (GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & (\regFile|dff|gen_bits:7:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & ((\regFile|registers[7][7]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:7:bit_ff|int_q~q\,
	datab => \regFile|registers[7][7]~combout\,
	datad => \regFile|Decoder0~3clkctrl_outclk\,
	combout => \regFile|registers[7][7]~combout\);

-- Location: LCCOMB_X24_Y8_N26
\regFile|registers[4][7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[4][7]~combout\ = (GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & ((\regFile|dff|gen_bits:7:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & (\regFile|registers[4][7]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][7]~combout\,
	datab => \regFile|dff|gen_bits:7:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~2clkctrl_outclk\,
	combout => \regFile|registers[4][7]~combout\);

-- Location: LCCOMB_X24_Y8_N8
\regFile|registers[6][7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[6][7]~combout\ = (GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & (\regFile|dff|gen_bits:7:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & ((\regFile|registers[6][7]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:7:bit_ff|int_q~q\,
	datac => \regFile|Decoder0~1clkctrl_outclk\,
	datad => \regFile|registers[6][7]~combout\,
	combout => \regFile|registers[6][7]~combout\);

-- Location: LCCOMB_X24_Y8_N12
\regFile|Mux8~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux8~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|registers[6][7]~combout\) # (\instructions|u1|srom|rom_block|auto_generated|q_a\(16))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & 
-- (\regFile|registers[4][7]~combout\ & ((!\instructions|u1|srom|rom_block|auto_generated|q_a\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][7]~combout\,
	datab => \regFile|registers[6][7]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	combout => \regFile|Mux8~0_combout\);

-- Location: LCCOMB_X24_Y8_N18
\regFile|Mux8~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux8~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|Mux8~0_combout\ & ((\regFile|registers[7][7]~combout\))) # (!\regFile|Mux8~0_combout\ & (\regFile|registers[5][7]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|Mux8~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[5][7]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datac => \regFile|registers[7][7]~combout\,
	datad => \regFile|Mux8~0_combout\,
	combout => \regFile|Mux8~1_combout\);

-- Location: LCCOMB_X24_Y8_N28
\regFile|Mux8~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux8~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & ((\regFile|Mux8~1_combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & (\regFile|Mux8~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datac => \regFile|Mux8~3_combout\,
	datad => \regFile|Mux8~1_combout\,
	combout => \regFile|Mux8~4_combout\);

-- Location: M9K_X26_Y9_N0
\datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0\ : fiftyfivenm_ram_block
-- pragma translate_off
GENERIC MAP (
	mem_init2 => X"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
	mem_init1 => X"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
	mem_init0 => X"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002A80055",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	init_file => "dataMemory.mif",
	init_file_layout => "port_a",
	logical_ram_name => "Memoryram:datamem|lpm_ram_dq:u_data_mem|altram:sram|altsyncram:ram_block|altsyncram_hj91:auto_generated|ALTSYNCRAM",
	operation_mode => "single_port",
	port_a_address_clear => "none",
	port_a_address_width => 8,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 18,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 255,
	port_a_logical_ram_depth => 256,
	port_a_logical_ram_width => 8,
	port_a_read_during_write_mode => "new_data_with_nbe_read",
	port_b_address_width => 8,
	port_b_data_width => 18,
	ram_block_type => "M9K")
-- pragma translate_on
PORT MAP (
	portawe => \controller|Memwrite~1_combout\,
	portare => VCC,
	clk0 => \GClock~inputclkctrl_outclk\,
	portadatain => \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAIN_bus\,
	portaaddr => \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTAADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \datamem|u_data_mem|sram|ram_block|auto_generated|ram_block1a0_PORTADATAOUT_bus\);

-- Location: LCCOMB_X24_Y11_N2
\writemux|o[7]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \writemux|o[7]~3_combout\ = (\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(7))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(7),
	datac => \controller|MemRead~0_combout\,
	datad => \ALU|mux8|o~16_combout\,
	combout => \writemux|o[7]~3_combout\);

-- Location: LCCOMB_X29_Y10_N0
\controller|RegWrite~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|RegWrite~0_combout\ = ((\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (\controller|Memwrite~0_combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(29)))) # (!\controller|ALUOp\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datab => \controller|Memwrite~0_combout\,
	datac => \controller|ALUOp\(1),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(29),
	combout => \controller|RegWrite~0_combout\);

-- Location: FF_X24_Y11_N3
\regFile|dff|gen_bits:7:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \writemux|o[7]~3_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	ena => \controller|RegWrite~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regFile|dff|gen_bits:7:bit_ff|int_q~q\);

-- Location: LCCOMB_X24_Y11_N30
\regFile|registers[3][7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[3][7]~combout\ = (GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & ((\regFile|dff|gen_bits:7:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & (\regFile|registers[3][7]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][7]~combout\,
	datac => \regFile|Decoder0~7clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:7:bit_ff|int_q~q\,
	combout => \regFile|registers[3][7]~combout\);

-- Location: LCCOMB_X25_Y8_N22
\regFile|Mux0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux0~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\regFile|registers[1][7]~combout\) # (\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- (\regFile|registers[0][7]~combout\ & ((!\instructions|u1|srom|rom_block|auto_generated|q_a\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[0][7]~combout\,
	datab => \regFile|registers[1][7]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux0~2_combout\);

-- Location: LCCOMB_X25_Y9_N22
\regFile|Mux0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux0~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|Mux0~2_combout\ & (\regFile|registers[3][7]~combout\)) # (!\regFile|Mux0~2_combout\ & ((\regFile|registers[2][7]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|Mux0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][7]~combout\,
	datab => \regFile|registers[2][7]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \regFile|Mux0~2_combout\,
	combout => \regFile|Mux0~3_combout\);

-- Location: LCCOMB_X24_Y8_N20
\regFile|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux0~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|registers[6][7]~combout\) # (\instructions|u1|srom|rom_block|auto_generated|q_a\(21))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & 
-- (\regFile|registers[4][7]~combout\ & ((!\instructions|u1|srom|rom_block|auto_generated|q_a\(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][7]~combout\,
	datab => \regFile|registers[6][7]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	combout => \regFile|Mux0~0_combout\);

-- Location: LCCOMB_X24_Y8_N10
\regFile|Mux0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux0~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|Mux0~0_combout\ & (\regFile|registers[7][7]~combout\)) # (!\regFile|Mux0~0_combout\ & ((\regFile|registers[5][7]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (\regFile|Mux0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datab => \regFile|Mux0~0_combout\,
	datac => \regFile|registers[7][7]~combout\,
	datad => \regFile|registers[5][7]~combout\,
	combout => \regFile|Mux0~1_combout\);

-- Location: LCCOMB_X25_Y9_N4
\regFile|Mux0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux0~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux0~1_combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux0~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datac => \regFile|Mux0~3_combout\,
	datad => \regFile|Mux0~1_combout\,
	combout => \regFile|Mux0~4_combout\);

-- Location: LCCOMB_X24_Y8_N22
\muxz|o[7]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxz|o[7]~7_combout\ = (\controller|Memwrite~0_combout\ & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(7))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & 
-- ((\regFile|Mux8~4_combout\))))) # (!\controller|Memwrite~0_combout\ & (((\regFile|Mux8~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \controller|Memwrite~0_combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(7),
	datad => \regFile|Mux8~4_combout\,
	combout => \muxz|o[7]~7_combout\);

-- Location: LCCOMB_X27_Y9_N22
\ALU|mux8|o~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~15_combout\ = (\ALU|mux8|o~0_combout\ & ((\regFile|Mux0~4_combout\ & ((\muxz|o[7]~7_combout\) # (\ALUcont|operation[0]~0_combout\))) # (!\regFile|Mux0~4_combout\ & (\muxz|o[7]~7_combout\ & \ALUcont|operation[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~0_combout\,
	datab => \regFile|Mux0~4_combout\,
	datac => \muxz|o[7]~7_combout\,
	datad => \ALUcont|operation[0]~0_combout\,
	combout => \ALU|mux8|o~15_combout\);

-- Location: LCCOMB_X23_Y9_N26
\muxz|o[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxz|o[4]~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & ((\controller|Memwrite~0_combout\ & (\instructions|u1|srom|rom_block|auto_generated|q_a\(4))) # (!\controller|Memwrite~0_combout\ & ((\regFile|Mux11~4_combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (((\regFile|Mux11~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(4),
	datac => \controller|Memwrite~0_combout\,
	datad => \regFile|Mux11~4_combout\,
	combout => \muxz|o[4]~4_combout\);

-- Location: LCCOMB_X24_Y11_N20
\ALU|adder_sub|Add0~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~11_combout\ = (\ALU|adder_sub|Add0~10\ & ((\muxz|o[4]~4_combout\ $ (\ALUcont|operation\(2))))) # (!\ALU|adder_sub|Add0~10\ & (\muxz|o[4]~4_combout\ $ (\ALUcont|operation\(2) $ (VCC))))
-- \ALU|adder_sub|Add0~12\ = CARRY((!\ALU|adder_sub|Add0~10\ & (\muxz|o[4]~4_combout\ $ (\ALUcont|operation\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[4]~4_combout\,
	datab => \ALUcont|operation\(2),
	datad => VCC,
	cin => \ALU|adder_sub|Add0~10\,
	combout => \ALU|adder_sub|Add0~11_combout\,
	cout => \ALU|adder_sub|Add0~12\);

-- Location: LCCOMB_X24_Y11_N22
\ALU|adder_sub|Add0~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~14_combout\ = (\ALU|adder_sub|Add0~12\ & (\muxz|o[5]~5_combout\ $ ((!\ALUcont|operation\(2))))) # (!\ALU|adder_sub|Add0~12\ & ((\muxz|o[5]~5_combout\ $ (\ALUcont|operation\(2))) # (GND)))
-- \ALU|adder_sub|Add0~15\ = CARRY((\muxz|o[5]~5_combout\ $ (!\ALUcont|operation\(2))) # (!\ALU|adder_sub|Add0~12\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[5]~5_combout\,
	datab => \ALUcont|operation\(2),
	datad => VCC,
	cin => \ALU|adder_sub|Add0~12\,
	combout => \ALU|adder_sub|Add0~14_combout\,
	cout => \ALU|adder_sub|Add0~15\);

-- Location: LCCOMB_X24_Y11_N24
\ALU|adder_sub|Add0~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~17_combout\ = (\ALU|adder_sub|Add0~15\ & ((\muxz|o[6]~6_combout\ $ (\ALUcont|operation\(2))))) # (!\ALU|adder_sub|Add0~15\ & (\muxz|o[6]~6_combout\ $ (\ALUcont|operation\(2) $ (VCC))))
-- \ALU|adder_sub|Add0~18\ = CARRY((!\ALU|adder_sub|Add0~15\ & (\muxz|o[6]~6_combout\ $ (\ALUcont|operation\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[6]~6_combout\,
	datab => \ALUcont|operation\(2),
	datad => VCC,
	cin => \ALU|adder_sub|Add0~15\,
	combout => \ALU|adder_sub|Add0~17_combout\,
	cout => \ALU|adder_sub|Add0~18\);

-- Location: LCCOMB_X24_Y11_N26
\ALU|adder_sub|Add0~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~20_combout\ = \ALUcont|operation\(2) $ (\ALU|adder_sub|Add0~18\ $ (\muxz|o[7]~7_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ALUcont|operation\(2),
	datad => \muxz|o[7]~7_combout\,
	cin => \ALU|adder_sub|Add0~18\,
	combout => \ALU|adder_sub|Add0~20_combout\);

-- Location: LCCOMB_X25_Y9_N6
\ALU|adder_sub|gen_adders:7:fa|ha2|o_result~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~0_combout\ = \regFile|Mux0~4_combout\ $ (((\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~20_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[7]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111010110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|adder_sub|int_b~0_combout\,
	datab => \muxz|o[7]~7_combout\,
	datac => \regFile|Mux0~4_combout\,
	datad => \ALU|adder_sub|Add0~20_combout\,
	combout => \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~0_combout\);

-- Location: LCCOMB_X25_Y11_N26
\regFile|registers[4][6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[4][6]~combout\ = (GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & ((\regFile|dff|gen_bits:6:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & (\regFile|registers[4][6]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][6]~combout\,
	datac => \regFile|Decoder0~2clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:6:bit_ff|int_q~q\,
	combout => \regFile|registers[4][6]~combout\);

-- Location: LCCOMB_X25_Y12_N22
\regFile|registers[6][6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[6][6]~combout\ = (GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & ((\regFile|dff|gen_bits:6:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & (\regFile|registers[6][6]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][6]~combout\,
	datac => \regFile|dff|gen_bits:6:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~1clkctrl_outclk\,
	combout => \regFile|registers[6][6]~combout\);

-- Location: LCCOMB_X25_Y11_N16
\regFile|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux1~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|registers[6][6]~combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (\regFile|registers[4][6]~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][6]~combout\,
	datab => \regFile|registers[6][6]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux1~0_combout\);

-- Location: LCCOMB_X25_Y11_N8
\regFile|registers[5][6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[5][6]~combout\ = (GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & (\regFile|dff|gen_bits:6:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & ((\regFile|registers[5][6]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:6:bit_ff|int_q~q\,
	datac => \regFile|registers[5][6]~combout\,
	datad => \regFile|Decoder0~0clkctrl_outclk\,
	combout => \regFile|registers[5][6]~combout\);

-- Location: LCCOMB_X25_Y12_N28
\regFile|registers[7][6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[7][6]~combout\ = (GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & ((\regFile|dff|gen_bits:6:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & (\regFile|registers[7][6]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[7][6]~combout\,
	datac => \regFile|Decoder0~3clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:6:bit_ff|int_q~q\,
	combout => \regFile|registers[7][6]~combout\);

-- Location: LCCOMB_X25_Y11_N14
\regFile|Mux1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux1~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|Mux1~0_combout\ & ((\regFile|registers[7][6]~combout\))) # (!\regFile|Mux1~0_combout\ & (\regFile|registers[5][6]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (\regFile|Mux1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datab => \regFile|Mux1~0_combout\,
	datac => \regFile|registers[5][6]~combout\,
	datad => \regFile|registers[7][6]~combout\,
	combout => \regFile|Mux1~1_combout\);

-- Location: LCCOMB_X25_Y13_N28
\regFile|registers[2][6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[2][6]~combout\ = (GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & ((\regFile|dff|gen_bits:6:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & (\regFile|registers[2][6]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[2][6]~combout\,
	datac => \regFile|Decoder0~4clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:6:bit_ff|int_q~q\,
	combout => \regFile|registers[2][6]~combout\);

-- Location: LCCOMB_X25_Y12_N30
\regFile|registers[1][6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[1][6]~combout\ = (GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & (\regFile|dff|gen_bits:6:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & ((\regFile|registers[1][6]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|dff|gen_bits:6:bit_ff|int_q~q\,
	datac => \regFile|registers[1][6]~combout\,
	datad => \regFile|Decoder0~5clkctrl_outclk\,
	combout => \regFile|registers[1][6]~combout\);

-- Location: LCCOMB_X24_Y12_N6
\regFile|registers[0][6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[0][6]~combout\ = (GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & ((\regFile|dff|gen_bits:6:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & (\regFile|registers[0][6]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[0][6]~combout\,
	datac => \regFile|dff|gen_bits:6:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~6clkctrl_outclk\,
	combout => \regFile|registers[0][6]~combout\);

-- Location: LCCOMB_X25_Y11_N24
\regFile|Mux1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux1~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|registers[1][6]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- (((\regFile|registers[0][6]~combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][6]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datac => \regFile|registers[0][6]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux1~2_combout\);

-- Location: LCCOMB_X25_Y11_N2
\regFile|Mux1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux1~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|Mux1~2_combout\ & (\regFile|registers[3][6]~combout\)) # (!\regFile|Mux1~2_combout\ & ((\regFile|registers[2][6]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|Mux1~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][6]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datac => \regFile|registers[2][6]~combout\,
	datad => \regFile|Mux1~2_combout\,
	combout => \regFile|Mux1~3_combout\);

-- Location: LCCOMB_X25_Y11_N20
\regFile|Mux1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux1~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux1~1_combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux1~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datac => \regFile|Mux1~1_combout\,
	datad => \regFile|Mux1~3_combout\,
	combout => \regFile|Mux1~4_combout\);

-- Location: LCCOMB_X25_Y11_N4
\ALU|adder_sub|Add0~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~19_combout\ = (\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~17_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[6]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|adder_sub|int_b~0_combout\,
	datab => \muxz|o[6]~6_combout\,
	datad => \ALU|adder_sub|Add0~17_combout\,
	combout => \ALU|adder_sub|Add0~19_combout\);

-- Location: LCCOMB_X24_Y10_N24
\regFile|registers[5][5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[5][5]~combout\ = (GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & (\regFile|dff|gen_bits:5:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~0clkctrl_outclk\) & ((\regFile|registers[5][5]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:5:bit_ff|int_q~q\,
	datac => \regFile|Decoder0~0clkctrl_outclk\,
	datad => \regFile|registers[5][5]~combout\,
	combout => \regFile|registers[5][5]~combout\);

-- Location: LCCOMB_X22_Y10_N18
\regFile|registers[7][5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[7][5]~combout\ = (GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & ((\regFile|dff|gen_bits:5:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & (\regFile|registers[7][5]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[7][5]~combout\,
	datac => \regFile|dff|gen_bits:5:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~3clkctrl_outclk\,
	combout => \regFile|registers[7][5]~combout\);

-- Location: LCCOMB_X23_Y13_N8
\regFile|registers[6][5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[6][5]~combout\ = (GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & ((\regFile|dff|gen_bits:5:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & (\regFile|registers[6][5]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[6][5]~combout\,
	datac => \regFile|dff|gen_bits:5:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~1clkctrl_outclk\,
	combout => \regFile|registers[6][5]~combout\);

-- Location: LCCOMB_X23_Y13_N22
\regFile|registers[4][5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[4][5]~combout\ = (GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & ((\regFile|dff|gen_bits:5:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~2clkctrl_outclk\) & (\regFile|registers[4][5]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][5]~combout\,
	datac => \regFile|dff|gen_bits:5:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~2clkctrl_outclk\,
	combout => \regFile|registers[4][5]~combout\);

-- Location: LCCOMB_X24_Y10_N12
\regFile|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux2~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (\regFile|registers[6][5]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|registers[4][5]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][5]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \regFile|registers[4][5]~combout\,
	combout => \regFile|Mux2~0_combout\);

-- Location: LCCOMB_X24_Y10_N22
\regFile|Mux2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux2~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|Mux2~0_combout\ & ((\regFile|registers[7][5]~combout\))) # (!\regFile|Mux2~0_combout\ & (\regFile|registers[5][5]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\regFile|Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datab => \regFile|registers[5][5]~combout\,
	datac => \regFile|registers[7][5]~combout\,
	datad => \regFile|Mux2~0_combout\,
	combout => \regFile|Mux2~1_combout\);

-- Location: LCCOMB_X23_Y9_N0
\regFile|registers[2][5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[2][5]~combout\ = (GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & (\regFile|dff|gen_bits:5:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & ((\regFile|registers[2][5]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:5:bit_ff|int_q~q\,
	datac => \regFile|Decoder0~4clkctrl_outclk\,
	datad => \regFile|registers[2][5]~combout\,
	combout => \regFile|registers[2][5]~combout\);

-- Location: LCCOMB_X24_Y10_N30
\regFile|registers[1][5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[1][5]~combout\ = (GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & ((\regFile|dff|gen_bits:5:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~5clkctrl_outclk\) & (\regFile|registers[1][5]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][5]~combout\,
	datac => \regFile|dff|gen_bits:5:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~5clkctrl_outclk\,
	combout => \regFile|registers[1][5]~combout\);

-- Location: LCCOMB_X24_Y10_N4
\regFile|registers[0][5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[0][5]~combout\ = (GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & ((\regFile|dff|gen_bits:5:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~6clkctrl_outclk\) & (\regFile|registers[0][5]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[0][5]~combout\,
	datac => \regFile|dff|gen_bits:5:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~6clkctrl_outclk\,
	combout => \regFile|registers[0][5]~combout\);

-- Location: LCCOMB_X24_Y10_N28
\regFile|Mux2~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux2~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(21))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (\regFile|registers[1][5]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|registers[0][5]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][5]~combout\,
	datab => \regFile|registers[0][5]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	combout => \regFile|Mux2~2_combout\);

-- Location: LCCOMB_X24_Y10_N18
\regFile|Mux2~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux2~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|Mux2~2_combout\ & (\regFile|registers[3][5]~combout\)) # (!\regFile|Mux2~2_combout\ & ((\regFile|registers[2][5]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][5]~combout\,
	datab => \regFile|registers[2][5]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \regFile|Mux2~2_combout\,
	combout => \regFile|Mux2~3_combout\);

-- Location: LCCOMB_X24_Y10_N20
\regFile|Mux2~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux2~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux2~1_combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux2~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datac => \regFile|Mux2~1_combout\,
	datad => \regFile|Mux2~3_combout\,
	combout => \regFile|Mux2~4_combout\);

-- Location: LCCOMB_X24_Y9_N28
\ALU|adder_sub|Add0~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~16_combout\ = (\ALU|adder_sub|int_b~0_combout\ & (\ALU|adder_sub|Add0~14_combout\)) # (!\ALU|adder_sub|int_b~0_combout\ & ((\muxz|o[5]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ALU|adder_sub|int_b~0_combout\,
	datac => \ALU|adder_sub|Add0~14_combout\,
	datad => \muxz|o[5]~5_combout\,
	combout => \ALU|adder_sub|Add0~16_combout\);

-- Location: LCCOMB_X24_Y9_N12
\ALU|adder_sub|gen_adders:3:fa|o_carry~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:3:fa|o_carry~0_combout\ = (\regFile|Mux4~4_combout\ & ((\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~9_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[3]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[3]~3_combout\,
	datab => \regFile|Mux4~4_combout\,
	datac => \ALU|adder_sub|int_b~0_combout\,
	datad => \ALU|adder_sub|Add0~9_combout\,
	combout => \ALU|adder_sub|gen_adders:3:fa|o_carry~0_combout\);

-- Location: LCCOMB_X24_Y9_N8
\ALU|adder_sub|Add0~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~13_combout\ = (\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~11_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[4]~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[4]~4_combout\,
	datac => \ALU|adder_sub|int_b~0_combout\,
	datad => \ALU|adder_sub|Add0~11_combout\,
	combout => \ALU|adder_sub|Add0~13_combout\);

-- Location: LCCOMB_X24_Y9_N22
\ALU|adder_sub|gen_adders:3:fa|o_carry~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:3:fa|o_carry~1_combout\ = (\regFile|Mux4~4_combout\) # ((\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~9_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[3]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[3]~3_combout\,
	datab => \regFile|Mux4~4_combout\,
	datac => \ALU|adder_sub|int_b~0_combout\,
	datad => \ALU|adder_sub|Add0~9_combout\,
	combout => \ALU|adder_sub|gen_adders:3:fa|o_carry~1_combout\);

-- Location: LCCOMB_X24_Y9_N0
\ALU|adder_sub|gen_adders:3:fa|o_carry~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:3:fa|o_carry~2_combout\ = (\ALU|adder_sub|gen_adders:3:fa|o_carry~1_combout\ & ((\regFile|Mux5~4_combout\ & ((\ALU|adder_sub|Add0~8_combout\) # (\ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\))) # (!\regFile|Mux5~4_combout\ & 
-- (\ALU|adder_sub|Add0~8_combout\ & \ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|adder_sub|gen_adders:3:fa|o_carry~1_combout\,
	datab => \regFile|Mux5~4_combout\,
	datac => \ALU|adder_sub|Add0~8_combout\,
	datad => \ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\,
	combout => \ALU|adder_sub|gen_adders:3:fa|o_carry~2_combout\);

-- Location: LCCOMB_X24_Y9_N2
\ALU|adder_sub|gen_adders:4:fa|o_carry~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:4:fa|o_carry~0_combout\ = (\regFile|Mux3~4_combout\ & ((\ALU|adder_sub|gen_adders:3:fa|o_carry~0_combout\) # ((\ALU|adder_sub|Add0~13_combout\) # (\ALU|adder_sub|gen_adders:3:fa|o_carry~2_combout\)))) # (!\regFile|Mux3~4_combout\ 
-- & (\ALU|adder_sub|Add0~13_combout\ & ((\ALU|adder_sub|gen_adders:3:fa|o_carry~0_combout\) # (\ALU|adder_sub|gen_adders:3:fa|o_carry~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|adder_sub|gen_adders:3:fa|o_carry~0_combout\,
	datab => \regFile|Mux3~4_combout\,
	datac => \ALU|adder_sub|Add0~13_combout\,
	datad => \ALU|adder_sub|gen_adders:3:fa|o_carry~2_combout\,
	combout => \ALU|adder_sub|gen_adders:4:fa|o_carry~0_combout\);

-- Location: LCCOMB_X24_Y9_N10
\ALU|adder_sub|gen_adders:5:fa|o_carry~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:5:fa|o_carry~0_combout\ = (\regFile|Mux2~4_combout\ & ((\ALU|adder_sub|Add0~16_combout\) # (\ALU|adder_sub|gen_adders:4:fa|o_carry~0_combout\))) # (!\regFile|Mux2~4_combout\ & (\ALU|adder_sub|Add0~16_combout\ & 
-- \ALU|adder_sub|gen_adders:4:fa|o_carry~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux2~4_combout\,
	datab => \ALU|adder_sub|Add0~16_combout\,
	datad => \ALU|adder_sub|gen_adders:4:fa|o_carry~0_combout\,
	combout => \ALU|adder_sub|gen_adders:5:fa|o_carry~0_combout\);

-- Location: LCCOMB_X25_Y9_N24
\ALU|adder_sub|gen_adders:7:fa|ha2|o_result\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~combout\ = \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~0_combout\ $ (((\regFile|Mux1~4_combout\ & ((\ALU|adder_sub|Add0~19_combout\) # (\ALU|adder_sub|gen_adders:5:fa|o_carry~0_combout\))) # 
-- (!\regFile|Mux1~4_combout\ & (\ALU|adder_sub|Add0~19_combout\ & \ALU|adder_sub|gen_adders:5:fa|o_carry~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~0_combout\,
	datab => \regFile|Mux1~4_combout\,
	datac => \ALU|adder_sub|Add0~19_combout\,
	datad => \ALU|adder_sub|gen_adders:5:fa|o_carry~0_combout\,
	combout => \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~combout\);

-- Location: LCCOMB_X25_Y9_N2
\ALU|mux8|o~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~16_combout\ = (\ALU|mux8|o~15_combout\) # ((!\ALUcont|operation~1_combout\ & \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ALU|mux8|o~15_combout\,
	datac => \ALUcont|operation~1_combout\,
	datad => \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~combout\,
	combout => \ALU|mux8|o~16_combout\);

-- Location: LCCOMB_X25_Y11_N6
\writemux|o[6]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \writemux|o[6]~4_combout\ = (\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(6))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \controller|MemRead~0_combout\,
	datac => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(6),
	datad => \ALU|mux8|o~14_combout\,
	combout => \writemux|o[6]~4_combout\);

-- Location: FF_X25_Y11_N7
\regFile|dff|gen_bits:6:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \writemux|o[6]~4_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	ena => \controller|RegWrite~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regFile|dff|gen_bits:6:bit_ff|int_q~q\);

-- Location: LCCOMB_X25_Y11_N12
\regFile|registers[3][6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[3][6]~combout\ = (GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & ((\regFile|dff|gen_bits:6:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & (\regFile|registers[3][6]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][6]~combout\,
	datac => \regFile|Decoder0~7clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:6:bit_ff|int_q~q\,
	combout => \regFile|registers[3][6]~combout\);

-- Location: LCCOMB_X25_Y12_N16
\regFile|Mux9~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux9~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|registers[1][6]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(17))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & 
-- (((\regFile|registers[0][6]~combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][6]~combout\,
	datab => \regFile|registers[0][6]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \regFile|Mux9~2_combout\);

-- Location: LCCOMB_X25_Y12_N26
\regFile|Mux9~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux9~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|Mux9~2_combout\ & (\regFile|registers[3][6]~combout\)) # (!\regFile|Mux9~2_combout\ & ((\regFile|registers[2][6]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|Mux9~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][6]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datac => \regFile|registers[2][6]~combout\,
	datad => \regFile|Mux9~2_combout\,
	combout => \regFile|Mux9~3_combout\);

-- Location: LCCOMB_X25_Y12_N4
\regFile|Mux9~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux9~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(17))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|registers[6][6]~combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (\regFile|registers[4][6]~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][6]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datac => \regFile|registers[6][6]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \regFile|Mux9~0_combout\);

-- Location: LCCOMB_X25_Y12_N18
\regFile|Mux9~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux9~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|Mux9~0_combout\ & ((\regFile|registers[7][6]~combout\))) # (!\regFile|Mux9~0_combout\ & (\regFile|registers[5][6]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|Mux9~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[5][6]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datac => \regFile|Mux9~0_combout\,
	datad => \regFile|registers[7][6]~combout\,
	combout => \regFile|Mux9~1_combout\);

-- Location: LCCOMB_X25_Y12_N20
\regFile|Mux9~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux9~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & ((\regFile|Mux9~1_combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & (\regFile|Mux9~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datac => \regFile|Mux9~3_combout\,
	datad => \regFile|Mux9~1_combout\,
	combout => \regFile|Mux9~4_combout\);

-- Location: LCCOMB_X25_Y12_N14
\muxz|o[6]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxz|o[6]~6_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & ((\controller|Memwrite~0_combout\ & (\instructions|u1|srom|rom_block|auto_generated|q_a\(6))) # (!\controller|Memwrite~0_combout\ & ((\regFile|Mux9~4_combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (((\regFile|Mux9~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datab => \controller|Memwrite~0_combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(6),
	datad => \regFile|Mux9~4_combout\,
	combout => \muxz|o[6]~6_combout\);

-- Location: LCCOMB_X25_Y11_N22
\ALU|mux8|o~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~13_combout\ = (\ALU|mux8|o~0_combout\ & ((\muxz|o[6]~6_combout\ & ((\regFile|Mux1~4_combout\) # (\ALUcont|operation[0]~0_combout\))) # (!\muxz|o[6]~6_combout\ & (\regFile|Mux1~4_combout\ & \ALUcont|operation[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[6]~6_combout\,
	datab => \regFile|Mux1~4_combout\,
	datac => \ALUcont|operation[0]~0_combout\,
	datad => \ALU|mux8|o~0_combout\,
	combout => \ALU|mux8|o~13_combout\);

-- Location: LCCOMB_X25_Y11_N28
\ALU|adder_sub|gen_adders:6:fa|ha2|o_result~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:6:fa|ha2|o_result~0_combout\ = \regFile|Mux1~4_combout\ $ (((\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~17_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[6]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111010110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|adder_sub|int_b~0_combout\,
	datab => \muxz|o[6]~6_combout\,
	datac => \regFile|Mux1~4_combout\,
	datad => \ALU|adder_sub|Add0~17_combout\,
	combout => \ALU|adder_sub|gen_adders:6:fa|ha2|o_result~0_combout\);

-- Location: LCCOMB_X25_Y11_N10
\ALU|mux8|o~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~14_combout\ = (\ALU|mux8|o~13_combout\) # ((!\ALUcont|operation~1_combout\ & (\ALU|adder_sub|gen_adders:6:fa|ha2|o_result~0_combout\ $ (\ALU|adder_sub|gen_adders:5:fa|o_carry~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~13_combout\,
	datab => \ALU|adder_sub|gen_adders:6:fa|ha2|o_result~0_combout\,
	datac => \ALUcont|operation~1_combout\,
	datad => \ALU|adder_sub|gen_adders:5:fa|o_carry~0_combout\,
	combout => \ALU|mux8|o~14_combout\);

-- Location: LCCOMB_X24_Y10_N10
\writemux|o[5]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \writemux|o[5]~2_combout\ = (\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(5))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(5),
	datac => \controller|MemRead~0_combout\,
	datad => \ALU|mux8|o~12_combout\,
	combout => \writemux|o[5]~2_combout\);

-- Location: FF_X24_Y10_N11
\regFile|dff|gen_bits:5:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \writemux|o[5]~2_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	ena => \controller|RegWrite~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regFile|dff|gen_bits:5:bit_ff|int_q~q\);

-- Location: LCCOMB_X23_Y11_N4
\regFile|registers[3][5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[3][5]~combout\ = (GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & (\regFile|dff|gen_bits:5:bit_ff|int_q~q\)) # (!GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & ((\regFile|registers[3][5]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|dff|gen_bits:5:bit_ff|int_q~q\,
	datac => \regFile|registers[3][5]~combout\,
	datad => \regFile|Decoder0~7clkctrl_outclk\,
	combout => \regFile|registers[3][5]~combout\);

-- Location: LCCOMB_X24_Y10_N8
\regFile|Mux10~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux10~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(16))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (\regFile|registers[1][5]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|registers[0][5]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][5]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datac => \regFile|registers[0][5]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	combout => \regFile|Mux10~2_combout\);

-- Location: LCCOMB_X23_Y9_N14
\regFile|Mux10~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux10~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|Mux10~2_combout\ & (\regFile|registers[3][5]~combout\)) # (!\regFile|Mux10~2_combout\ & ((\regFile|registers[2][5]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|Mux10~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][5]~combout\,
	datab => \regFile|registers[2][5]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datad => \regFile|Mux10~2_combout\,
	combout => \regFile|Mux10~3_combout\);

-- Location: LCCOMB_X24_Y10_N0
\regFile|Mux10~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux10~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(17))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|registers[6][5]~combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (\regFile|registers[4][5]~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datab => \regFile|registers[4][5]~combout\,
	datac => \regFile|registers[6][5]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \regFile|Mux10~0_combout\);

-- Location: LCCOMB_X24_Y10_N2
\regFile|Mux10~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux10~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|Mux10~0_combout\ & ((\regFile|registers[7][5]~combout\))) # (!\regFile|Mux10~0_combout\ & (\regFile|registers[5][5]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|Mux10~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datab => \regFile|registers[5][5]~combout\,
	datac => \regFile|registers[7][5]~combout\,
	datad => \regFile|Mux10~0_combout\,
	combout => \regFile|Mux10~1_combout\);

-- Location: LCCOMB_X23_Y9_N28
\regFile|Mux10~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux10~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & ((\regFile|Mux10~1_combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & (\regFile|Mux10~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datac => \regFile|Mux10~3_combout\,
	datad => \regFile|Mux10~1_combout\,
	combout => \regFile|Mux10~4_combout\);

-- Location: LCCOMB_X23_Y9_N20
\muxz|o[5]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxz|o[5]~5_combout\ = (\controller|Memwrite~0_combout\ & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(5))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & 
-- ((\regFile|Mux10~4_combout\))))) # (!\controller|Memwrite~0_combout\ & (((\regFile|Mux10~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(5),
	datab => \controller|Memwrite~0_combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datad => \regFile|Mux10~4_combout\,
	combout => \muxz|o[5]~5_combout\);

-- Location: LCCOMB_X24_Y10_N16
\ALU|adder_sub|gen_adders:5:fa|ha2|o_result~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:5:fa|ha2|o_result~0_combout\ = \regFile|Mux2~4_combout\ $ (((\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~14_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[5]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[5]~5_combout\,
	datab => \regFile|Mux2~4_combout\,
	datac => \ALU|adder_sub|int_b~0_combout\,
	datad => \ALU|adder_sub|Add0~14_combout\,
	combout => \ALU|adder_sub|gen_adders:5:fa|ha2|o_result~0_combout\);

-- Location: LCCOMB_X24_Y10_N6
\ALU|mux8|o~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~11_combout\ = (\ALU|mux8|o~0_combout\ & ((\muxz|o[5]~5_combout\ & ((\regFile|Mux2~4_combout\) # (\ALUcont|operation[0]~0_combout\))) # (!\muxz|o[5]~5_combout\ & (\regFile|Mux2~4_combout\ & \ALUcont|operation[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[5]~5_combout\,
	datab => \regFile|Mux2~4_combout\,
	datac => \ALUcont|operation[0]~0_combout\,
	datad => \ALU|mux8|o~0_combout\,
	combout => \ALU|mux8|o~11_combout\);

-- Location: LCCOMB_X25_Y10_N4
\ALU|mux8|o~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~12_combout\ = (\ALU|mux8|o~11_combout\) # ((!\ALUcont|operation~1_combout\ & (\ALU|adder_sub|gen_adders:5:fa|ha2|o_result~0_combout\ $ (\ALU|adder_sub|gen_adders:4:fa|o_carry~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|adder_sub|gen_adders:5:fa|ha2|o_result~0_combout\,
	datab => \ALUcont|operation~1_combout\,
	datac => \ALU|mux8|o~11_combout\,
	datad => \ALU|adder_sub|gen_adders:4:fa|o_carry~0_combout\,
	combout => \ALU|mux8|o~12_combout\);

-- Location: LCCOMB_X24_Y7_N0
\writemux|o[4]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \writemux|o[4]~1_combout\ = (\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(4))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(4),
	datac => \controller|MemRead~0_combout\,
	datad => \ALU|mux8|o~10_combout\,
	combout => \writemux|o[4]~1_combout\);

-- Location: FF_X24_Y7_N1
\regFile|dff|gen_bits:4:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \writemux|o[4]~1_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	ena => \controller|RegWrite~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regFile|dff|gen_bits:4:bit_ff|int_q~q\);

-- Location: LCCOMB_X23_Y8_N24
\regFile|registers[6][4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[6][4]~combout\ = (GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & ((\regFile|dff|gen_bits:4:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & (\regFile|registers[6][4]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[6][4]~combout\,
	datac => \regFile|Decoder0~1clkctrl_outclk\,
	datad => \regFile|dff|gen_bits:4:bit_ff|int_q~q\,
	combout => \regFile|registers[6][4]~combout\);

-- Location: LCCOMB_X24_Y11_N28
\regFile|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux3~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|registers[6][4]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(21))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & 
-- (((\regFile|registers[4][4]~combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][4]~combout\,
	datab => \regFile|registers[4][4]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	combout => \regFile|Mux3~0_combout\);

-- Location: LCCOMB_X25_Y9_N8
\regFile|Mux3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux3~1_combout\ = (\regFile|Mux3~0_combout\ & (((\regFile|registers[7][4]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21)))) # (!\regFile|Mux3~0_combout\ & (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- (\regFile|registers[5][4]~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux3~0_combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datac => \regFile|registers[5][4]~combout\,
	datad => \regFile|registers[7][4]~combout\,
	combout => \regFile|Mux3~1_combout\);

-- Location: LCCOMB_X25_Y9_N18
\regFile|Mux3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux3~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|registers[1][4]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- (((!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & \regFile|registers[0][4]~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datab => \regFile|registers[1][4]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \regFile|registers[0][4]~combout\,
	combout => \regFile|Mux3~2_combout\);

-- Location: LCCOMB_X25_Y9_N16
\regFile|Mux3~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux3~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|Mux3~2_combout\ & (\regFile|registers[3][4]~combout\)) # (!\regFile|Mux3~2_combout\ & ((\regFile|registers[2][4]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|Mux3~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][4]~combout\,
	datab => \regFile|registers[2][4]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datad => \regFile|Mux3~2_combout\,
	combout => \regFile|Mux3~3_combout\);

-- Location: LCCOMB_X25_Y9_N10
\regFile|Mux3~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux3~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux3~1_combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux3~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datac => \regFile|Mux3~1_combout\,
	datad => \regFile|Mux3~3_combout\,
	combout => \regFile|Mux3~4_combout\);

-- Location: LCCOMB_X23_Y9_N12
\ALU|mux8|o~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~9_combout\ = (\ALU|mux8|o~0_combout\ & ((\regFile|Mux3~4_combout\ & ((\muxz|o[4]~4_combout\) # (\ALUcont|operation[0]~0_combout\))) # (!\regFile|Mux3~4_combout\ & (\muxz|o[4]~4_combout\ & \ALUcont|operation[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux3~4_combout\,
	datab => \ALU|mux8|o~0_combout\,
	datac => \muxz|o[4]~4_combout\,
	datad => \ALUcont|operation[0]~0_combout\,
	combout => \ALU|mux8|o~9_combout\);

-- Location: LCCOMB_X24_Y9_N30
\ALU|adder_sub|gen_adders:3:fa|o_carry~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:3:fa|o_carry~3_combout\ = (\ALU|adder_sub|gen_adders:3:fa|o_carry~0_combout\) # (\ALU|adder_sub|gen_adders:3:fa|o_carry~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|adder_sub|gen_adders:3:fa|o_carry~0_combout\,
	datad => \ALU|adder_sub|gen_adders:3:fa|o_carry~2_combout\,
	combout => \ALU|adder_sub|gen_adders:3:fa|o_carry~3_combout\);

-- Location: LCCOMB_X24_Y9_N16
\ALU|adder_sub|gen_adders:4:fa|ha2|o_result~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:4:fa|ha2|o_result~0_combout\ = \regFile|Mux3~4_combout\ $ (((\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~11_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[4]~4_combout\,
	datab => \regFile|Mux3~4_combout\,
	datac => \ALU|adder_sub|int_b~0_combout\,
	datad => \ALU|adder_sub|Add0~11_combout\,
	combout => \ALU|adder_sub|gen_adders:4:fa|ha2|o_result~0_combout\);

-- Location: LCCOMB_X24_Y9_N26
\ALU|mux8|o~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~10_combout\ = (\ALU|mux8|o~9_combout\) # ((!\ALUcont|operation~1_combout\ & (\ALU|adder_sub|gen_adders:3:fa|o_carry~3_combout\ $ (\ALU|adder_sub|gen_adders:4:fa|ha2|o_result~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~9_combout\,
	datab => \ALUcont|operation~1_combout\,
	datac => \ALU|adder_sub|gen_adders:3:fa|o_carry~3_combout\,
	datad => \ALU|adder_sub|gen_adders:4:fa|ha2|o_result~0_combout\,
	combout => \ALU|mux8|o~10_combout\);

-- Location: LCCOMB_X27_Y11_N2
\writemux|o[2]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \writemux|o[2]~7_combout\ = (\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(2))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \controller|MemRead~0_combout\,
	datac => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(2),
	datad => \ALU|mux8|o~6_combout\,
	combout => \writemux|o[2]~7_combout\);

-- Location: FF_X27_Y11_N3
\regFile|dff|gen_bits:2:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \writemux|o[2]~7_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	ena => \controller|RegWrite~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regFile|dff|gen_bits:2:bit_ff|int_q~q\);

-- Location: LCCOMB_X27_Y11_N30
\regFile|registers[3][2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[3][2]~combout\ = (GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & ((\regFile|dff|gen_bits:2:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~7clkctrl_outclk\) & (\regFile|registers[3][2]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][2]~combout\,
	datac => \regFile|dff|gen_bits:2:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~7clkctrl_outclk\,
	combout => \regFile|registers[3][2]~combout\);

-- Location: LCCOMB_X25_Y10_N18
\regFile|Mux13~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux13~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|registers[1][2]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(17))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & 
-- (((\regFile|registers[0][2]~combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][2]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datac => \regFile|registers[0][2]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \regFile|Mux13~2_combout\);

-- Location: LCCOMB_X25_Y10_N8
\regFile|Mux13~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux13~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|Mux13~2_combout\ & (\regFile|registers[3][2]~combout\)) # (!\regFile|Mux13~2_combout\ & ((\regFile|registers[2][2]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|Mux13~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[3][2]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datac => \regFile|registers[2][2]~combout\,
	datad => \regFile|Mux13~2_combout\,
	combout => \regFile|Mux13~3_combout\);

-- Location: LCCOMB_X25_Y10_N2
\regFile|Mux13~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux13~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(17))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|registers[6][2]~combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (\regFile|registers[4][2]~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][2]~combout\,
	datab => \regFile|registers[6][2]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	combout => \regFile|Mux13~0_combout\);

-- Location: LCCOMB_X25_Y10_N24
\regFile|Mux13~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux13~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|Mux13~0_combout\ & (\regFile|registers[7][2]~combout\)) # (!\regFile|Mux13~0_combout\ & ((\regFile|registers[5][2]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|Mux13~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[7][2]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datac => \regFile|registers[5][2]~combout\,
	datad => \regFile|Mux13~0_combout\,
	combout => \regFile|Mux13~1_combout\);

-- Location: LCCOMB_X25_Y10_N6
\regFile|Mux13~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux13~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & ((\regFile|Mux13~1_combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & (\regFile|Mux13~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datac => \regFile|Mux13~3_combout\,
	datad => \regFile|Mux13~1_combout\,
	combout => \regFile|Mux13~4_combout\);

-- Location: LCCOMB_X25_Y10_N0
\muxz|o[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \muxz|o[2]~2_combout\ = (\controller|Memwrite~0_combout\ & ((\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & (\instructions|u1|srom|rom_block|auto_generated|q_a\(2))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(31) & 
-- ((\regFile|Mux13~4_combout\))))) # (!\controller|Memwrite~0_combout\ & (((\regFile|Mux13~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(2),
	datab => \controller|Memwrite~0_combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	datad => \regFile|Mux13~4_combout\,
	combout => \muxz|o[2]~2_combout\);

-- Location: LCCOMB_X25_Y8_N28
\ALU|mux8|o~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~5_combout\ = (\ALU|mux8|o~0_combout\ & ((\ALUcont|operation[0]~0_combout\ & ((\muxz|o[2]~2_combout\) # (\regFile|Mux5~4_combout\))) # (!\ALUcont|operation[0]~0_combout\ & (\muxz|o[2]~2_combout\ & \regFile|Mux5~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALUcont|operation[0]~0_combout\,
	datab => \muxz|o[2]~2_combout\,
	datac => \regFile|Mux5~4_combout\,
	datad => \ALU|mux8|o~0_combout\,
	combout => \ALU|mux8|o~5_combout\);

-- Location: LCCOMB_X25_Y10_N30
\ALU|adder_sub|gen_adders:2:fa|ha2|o_result~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:2:fa|ha2|o_result~2_combout\ = \ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\ $ (((\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux5~1_combout\))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux5~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111010110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datab => \regFile|Mux5~3_combout\,
	datac => \ALU|adder_sub|gen_adders:1:fa|o_carry~0_combout\,
	datad => \regFile|Mux5~1_combout\,
	combout => \ALU|adder_sub|gen_adders:2:fa|ha2|o_result~2_combout\);

-- Location: LCCOMB_X25_Y10_N26
\ALU|mux8|o~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~6_combout\ = (\ALU|mux8|o~5_combout\) # ((!\ALUcont|operation~1_combout\ & (\ALU|adder_sub|gen_adders:2:fa|ha2|o_result~2_combout\ $ (\ALU|adder_sub|Add0~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~5_combout\,
	datab => \ALUcont|operation~1_combout\,
	datac => \ALU|adder_sub|gen_adders:2:fa|ha2|o_result~2_combout\,
	datad => \ALU|adder_sub|Add0~8_combout\,
	combout => \ALU|mux8|o~6_combout\);

-- Location: LCCOMB_X25_Y8_N6
\writemux|o[1]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \writemux|o[1]~6_combout\ = (\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(1))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(1),
	datac => \ALU|mux8|o~4_combout\,
	datad => \controller|MemRead~0_combout\,
	combout => \writemux|o[1]~6_combout\);

-- Location: FF_X25_Y8_N7
\regFile|dff|gen_bits:1:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \writemux|o[1]~6_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	ena => \controller|RegWrite~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regFile|dff|gen_bits:1:bit_ff|int_q~q\);

-- Location: LCCOMB_X25_Y8_N30
\regFile|registers[6][1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[6][1]~combout\ = (GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & ((\regFile|dff|gen_bits:1:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~1clkctrl_outclk\) & (\regFile|registers[6][1]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][1]~combout\,
	datac => \regFile|dff|gen_bits:1:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~1clkctrl_outclk\,
	combout => \regFile|registers[6][1]~combout\);

-- Location: LCCOMB_X25_Y7_N0
\regFile|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux6~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (\regFile|registers[6][1]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|registers[4][1]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][1]~combout\,
	datab => \regFile|registers[4][1]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux6~0_combout\);

-- Location: LCCOMB_X25_Y7_N26
\regFile|Mux6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux6~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|Mux6~0_combout\ & ((\regFile|registers[7][1]~combout\))) # (!\regFile|Mux6~0_combout\ & (\regFile|registers[5][1]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (\regFile|Mux6~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datab => \regFile|Mux6~0_combout\,
	datac => \regFile|registers[5][1]~combout\,
	datad => \regFile|registers[7][1]~combout\,
	combout => \regFile|Mux6~1_combout\);

-- Location: LCCOMB_X25_Y7_N28
\regFile|Mux6~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux6~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|registers[1][1]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- (((\regFile|registers[0][1]~combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datab => \regFile|registers[1][1]~combout\,
	datac => \regFile|registers[0][1]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux6~2_combout\);

-- Location: LCCOMB_X25_Y7_N10
\regFile|Mux6~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux6~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|Mux6~2_combout\ & ((\regFile|registers[3][1]~combout\))) # (!\regFile|Mux6~2_combout\ & (\regFile|registers[2][1]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|Mux6~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datab => \regFile|registers[2][1]~combout\,
	datac => \regFile|registers[3][1]~combout\,
	datad => \regFile|Mux6~2_combout\,
	combout => \regFile|Mux6~3_combout\);

-- Location: LCCOMB_X25_Y7_N24
\regFile|Mux6~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux6~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux6~1_combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux6~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datac => \regFile|Mux6~1_combout\,
	datad => \regFile|Mux6~3_combout\,
	combout => \regFile|Mux6~4_combout\);

-- Location: LCCOMB_X25_Y8_N26
\ALU|mux8|o~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~3_combout\ = (\ALU|mux8|o~0_combout\ & ((\regFile|Mux6~4_combout\ & ((\muxz|o[1]~1_combout\) # (\ALUcont|operation[0]~0_combout\))) # (!\regFile|Mux6~4_combout\ & (\muxz|o[1]~1_combout\ & \ALUcont|operation[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~0_combout\,
	datab => \regFile|Mux6~4_combout\,
	datac => \muxz|o[1]~1_combout\,
	datad => \ALUcont|operation[0]~0_combout\,
	combout => \ALU|mux8|o~3_combout\);

-- Location: LCCOMB_X25_Y8_N16
\ALU|adder_sub|gen_adders:1:fa|ha2|o_result\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|gen_adders:1:fa|ha2|o_result~combout\ = \regFile|Mux6~4_combout\ $ (\ALU|adder_sub|Add0~5_combout\ $ (((\regFile|Mux7~4_combout\ & \ALU|adder_sub|Add0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux6~4_combout\,
	datab => \regFile|Mux7~4_combout\,
	datac => \ALU|adder_sub|Add0~5_combout\,
	datad => \ALU|adder_sub|Add0~2_combout\,
	combout => \ALU|adder_sub|gen_adders:1:fa|ha2|o_result~combout\);

-- Location: LCCOMB_X25_Y8_N14
\ALU|mux8|o~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~4_combout\ = (\ALU|mux8|o~3_combout\) # ((!\ALUcont|operation~1_combout\ & \ALU|adder_sub|gen_adders:1:fa|ha2|o_result~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~3_combout\,
	datac => \ALUcont|operation~1_combout\,
	datad => \ALU|adder_sub|gen_adders:1:fa|ha2|o_result~combout\,
	combout => \ALU|mux8|o~4_combout\);

-- Location: LCCOMB_X24_Y7_N18
\writemux|o[3]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \writemux|o[3]~5_combout\ = (\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(3))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(3),
	datac => \controller|MemRead~0_combout\,
	datad => \ALU|mux8|o~8_combout\,
	combout => \writemux|o[3]~5_combout\);

-- Location: FF_X24_Y7_N19
\regFile|dff|gen_bits:3:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \writemux|o[3]~5_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	ena => \controller|RegWrite~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regFile|dff|gen_bits:3:bit_ff|int_q~q\);

-- Location: LCCOMB_X24_Y6_N0
\regFile|registers[2][3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[2][3]~combout\ = (GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & ((\regFile|dff|gen_bits:3:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~4clkctrl_outclk\) & (\regFile|registers[2][3]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \regFile|registers[2][3]~combout\,
	datac => \regFile|dff|gen_bits:3:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~4clkctrl_outclk\,
	combout => \regFile|registers[2][3]~combout\);

-- Location: LCCOMB_X24_Y7_N16
\regFile|Mux4~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux4~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & ((\regFile|registers[1][3]~combout\) # ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- (((\regFile|registers[0][3]~combout\ & !\instructions|u1|srom|rom_block|auto_generated|q_a\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[1][3]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datac => \regFile|registers[0][3]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux4~2_combout\);

-- Location: LCCOMB_X24_Y7_N22
\regFile|Mux4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux4~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|Mux4~2_combout\ & ((\regFile|registers[3][3]~combout\))) # (!\regFile|Mux4~2_combout\ & (\regFile|registers[2][3]~combout\)))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (((\regFile|Mux4~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	datab => \regFile|registers[2][3]~combout\,
	datac => \regFile|registers[3][3]~combout\,
	datad => \regFile|Mux4~2_combout\,
	combout => \regFile|Mux4~3_combout\);

-- Location: LCCOMB_X24_Y7_N12
\regFile|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux4~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(22))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & (\regFile|registers[6][3]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(22) & ((\regFile|registers[4][3]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[6][3]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	datac => \regFile|registers[4][3]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(22),
	combout => \regFile|Mux4~0_combout\);

-- Location: LCCOMB_X24_Y7_N10
\regFile|Mux4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux4~1_combout\ = (\regFile|Mux4~0_combout\ & (((\regFile|registers[7][3]~combout\) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(21))))) # (!\regFile|Mux4~0_combout\ & (\regFile|registers[5][3]~combout\ & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux4~0_combout\,
	datab => \regFile|registers[5][3]~combout\,
	datac => \regFile|registers[7][3]~combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(21),
	combout => \regFile|Mux4~1_combout\);

-- Location: LCCOMB_X25_Y9_N26
\regFile|Mux4~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux4~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & ((\regFile|Mux4~1_combout\))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(23) & (\regFile|Mux4~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(23),
	datac => \regFile|Mux4~3_combout\,
	datad => \regFile|Mux4~1_combout\,
	combout => \regFile|Mux4~4_combout\);

-- Location: LCCOMB_X25_Y9_N14
\ALU|adder_sub|WideOr0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|WideOr0~1_combout\ = (\regFile|Mux4~4_combout\) # ((\regFile|Mux5~4_combout\) # ((\regFile|Mux0~4_combout\) # (\regFile|Mux6~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux4~4_combout\,
	datab => \regFile|Mux5~4_combout\,
	datac => \regFile|Mux0~4_combout\,
	datad => \regFile|Mux6~4_combout\,
	combout => \ALU|adder_sub|WideOr0~1_combout\);

-- Location: LCCOMB_X25_Y9_N0
\ALU|adder_sub|WideOr0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|WideOr0~0_combout\ = (\regFile|Mux3~4_combout\) # ((\regFile|Mux2~4_combout\) # ((\regFile|Mux7~4_combout\) # (\regFile|Mux1~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux3~4_combout\,
	datab => \regFile|Mux2~4_combout\,
	datac => \regFile|Mux7~4_combout\,
	datad => \regFile|Mux1~4_combout\,
	combout => \ALU|adder_sub|WideOr0~0_combout\);

-- Location: LCCOMB_X25_Y9_N12
\ALU|adder_sub|int_b~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|int_b~0_combout\ = (\ALUcont|operation\(2) & ((\ALU|adder_sub|WideOr0~1_combout\) # (\ALU|adder_sub|WideOr0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ALUcont|operation\(2),
	datac => \ALU|adder_sub|WideOr0~1_combout\,
	datad => \ALU|adder_sub|WideOr0~0_combout\,
	combout => \ALU|adder_sub|int_b~0_combout\);

-- Location: LCCOMB_X24_Y9_N20
\ALU|adder_sub|Add0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|adder_sub|Add0~2_combout\ = (\ALU|adder_sub|int_b~0_combout\ & ((\ALU|adder_sub|Add0~0_combout\))) # (!\ALU|adder_sub|int_b~0_combout\ & (\muxz|o[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \muxz|o[0]~0_combout\,
	datac => \ALU|adder_sub|int_b~0_combout\,
	datad => \ALU|adder_sub|Add0~0_combout\,
	combout => \ALU|adder_sub|Add0~2_combout\);

-- Location: LCCOMB_X25_Y8_N24
\ALU|mux8|o~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|mux8|o~2_combout\ = (\ALU|mux8|o~1_combout\) # ((!\ALUcont|operation~1_combout\ & (\regFile|Mux7~4_combout\ $ (\ALU|adder_sub|Add0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux7~4_combout\,
	datab => \ALUcont|operation~1_combout\,
	datac => \ALU|mux8|o~1_combout\,
	datad => \ALU|adder_sub|Add0~2_combout\,
	combout => \ALU|mux8|o~2_combout\);

-- Location: LCCOMB_X24_Y10_N26
\writemux|o[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \writemux|o[0]~0_combout\ = (\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(0))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(0),
	datac => \controller|MemRead~0_combout\,
	datad => \ALU|mux8|o~2_combout\,
	combout => \writemux|o[0]~0_combout\);

-- Location: FF_X24_Y10_N27
\regFile|dff|gen_bits:0:bit_ff|int_q\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \GClock~inputclkctrl_outclk\,
	d => \writemux|o[0]~0_combout\,
	clrn => \GReset~inputclkctrl_outclk\,
	ena => \controller|RegWrite~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regFile|dff|gen_bits:0:bit_ff|int_q~q\);

-- Location: LCCOMB_X23_Y10_N22
\regFile|registers[7][0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|registers[7][0]~combout\ = (GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & ((\regFile|dff|gen_bits:0:bit_ff|int_q~q\))) # (!GLOBAL(\regFile|Decoder0~3clkctrl_outclk\) & (\regFile|registers[7][0]~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[7][0]~combout\,
	datac => \regFile|dff|gen_bits:0:bit_ff|int_q~q\,
	datad => \regFile|Decoder0~3clkctrl_outclk\,
	combout => \regFile|registers[7][0]~combout\);

-- Location: LCCOMB_X23_Y10_N10
\regFile|Mux15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux15~0_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|registers[6][0]~combout\) # (\instructions|u1|srom|rom_block|auto_generated|q_a\(16))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & 
-- (\regFile|registers[4][0]~combout\ & ((!\instructions|u1|srom|rom_block|auto_generated|q_a\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[4][0]~combout\,
	datab => \regFile|registers[6][0]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	combout => \regFile|Mux15~0_combout\);

-- Location: LCCOMB_X23_Y10_N8
\regFile|Mux15~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux15~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|Mux15~0_combout\ & (\regFile|registers[7][0]~combout\)) # (!\regFile|Mux15~0_combout\ & ((\regFile|registers[5][0]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (((\regFile|Mux15~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|registers[7][0]~combout\,
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datac => \regFile|registers[5][0]~combout\,
	datad => \regFile|Mux15~0_combout\,
	combout => \regFile|Mux15~1_combout\);

-- Location: LCCOMB_X23_Y10_N18
\regFile|Mux15~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux15~2_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\instructions|u1|srom|rom_block|auto_generated|q_a\(16))))) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & 
-- ((\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & (\regFile|registers[1][0]~combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(16) & ((\regFile|registers[0][0]~combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datab => \regFile|registers[1][0]~combout\,
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(16),
	datad => \regFile|registers[0][0]~combout\,
	combout => \regFile|Mux15~2_combout\);

-- Location: LCCOMB_X23_Y10_N0
\regFile|Mux15~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux15~3_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & ((\regFile|Mux15~2_combout\ & (\regFile|registers[3][0]~combout\)) # (!\regFile|Mux15~2_combout\ & ((\regFile|registers[2][0]~combout\))))) # 
-- (!\instructions|u1|srom|rom_block|auto_generated|q_a\(17) & (((\regFile|Mux15~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(17),
	datab => \regFile|registers[3][0]~combout\,
	datac => \regFile|registers[2][0]~combout\,
	datad => \regFile|Mux15~2_combout\,
	combout => \regFile|Mux15~3_combout\);

-- Location: LCCOMB_X23_Y10_N2
\regFile|Mux15~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \regFile|Mux15~4_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & (\regFile|Mux15~1_combout\)) # (!\instructions|u1|srom|rom_block|auto_generated|q_a\(18) & ((\regFile|Mux15~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instructions|u1|srom|rom_block|auto_generated|q_a\(18),
	datac => \regFile|Mux15~1_combout\,
	datad => \regFile|Mux15~3_combout\,
	combout => \regFile|Mux15~4_combout\);

-- Location: LCCOMB_X24_Y12_N24
\mux_out|o[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o[0]~0_combout\ = (\mux_out|sC~0_combout\ & ((\regFile|Mux7~4_combout\) # ((\mux_out|sD~0_combout\ & \regFile|Mux15~4_combout\)))) # (!\mux_out|sC~0_combout\ & (\mux_out|sD~0_combout\ & (\regFile|Mux15~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|sC~0_combout\,
	datab => \mux_out|sD~0_combout\,
	datac => \regFile|Mux15~4_combout\,
	datad => \regFile|Mux7~4_combout\,
	combout => \mux_out|o[0]~0_combout\);

-- Location: LCCOMB_X23_Y10_N28
\mux_out|o[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o[0]~1_combout\ = (\mux_out|o[0]~0_combout\) # ((!\mux_out|sA~0_combout\ & \PC|PCreg|gen_bits:0:bit_ff|int_q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|sA~0_combout\,
	datab => \PC|PCreg|gen_bits:0:bit_ff|int_q~q\,
	datad => \mux_out|o[0]~0_combout\,
	combout => \mux_out|o[0]~1_combout\);

-- Location: LCCOMB_X27_Y9_N2
\mux_out|o[0]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o[0]~2_combout\ = (\ValueSelect[0]~input_o\ & ((\ValueSelect[1]~input_o\ & (\controller|RegWrite~0_combout\)) # (!\ValueSelect[1]~input_o\ & ((\ALUcont|operation[0]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \controller|RegWrite~0_combout\,
	datab => \ALUcont|operation[0]~0_combout\,
	datac => \ValueSelect[1]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|o[0]~2_combout\);

-- Location: LCCOMB_X27_Y9_N12
\mux_out|o[0]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o[0]~3_combout\ = (\mux_out|o[0]~2_combout\) # ((!\ValueSelect[0]~input_o\ & (\ValueSelect[1]~input_o\ & !\controller|ALUOp\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[0]~input_o\,
	datab => \mux_out|o[0]~2_combout\,
	datac => \ValueSelect[1]~input_o\,
	datad => \controller|ALUOp\(1),
	combout => \mux_out|o[0]~3_combout\);

-- Location: LCCOMB_X27_Y9_N18
\mux_out|sB~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sB~0_combout\ = (!\ValueSelect[2]~input_o\ & (!\ValueSelect[1]~input_o\ & \ValueSelect[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[2]~input_o\,
	datac => \ValueSelect[1]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|sB~0_combout\);

-- Location: LCCOMB_X27_Y9_N20
\mux_out|o[0]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o[0]~4_combout\ = (\mux_out|o[0]~3_combout\ & ((\ValueSelect[2]~input_o\) # ((\ALU|mux8|o~2_combout\ & \mux_out|sB~0_combout\)))) # (!\mux_out|o[0]~3_combout\ & (\ALU|mux8|o~2_combout\ & ((\mux_out|sB~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|o[0]~3_combout\,
	datab => \ALU|mux8|o~2_combout\,
	datac => \ValueSelect[2]~input_o\,
	datad => \mux_out|sB~0_combout\,
	combout => \mux_out|o[0]~4_combout\);

-- Location: LCCOMB_X27_Y9_N10
\mux_out|sE~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sE~0_combout\ = (\ValueSelect[2]~input_o\ & (!\ValueSelect[1]~input_o\ & !\ValueSelect[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[2]~input_o\,
	datac => \ValueSelect[1]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|sE~0_combout\);

-- Location: LCCOMB_X27_Y9_N4
\mux_out|o[0]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o[0]~5_combout\ = (\mux_out|o[0]~1_combout\) # ((\mux_out|o[0]~4_combout\) # ((\writemux|o[0]~0_combout\ & \mux_out|sE~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|o[0]~1_combout\,
	datab => \mux_out|o[0]~4_combout\,
	datac => \writemux|o[0]~0_combout\,
	datad => \mux_out|sE~0_combout\,
	combout => \mux_out|o[0]~5_combout\);

-- Location: LCCOMB_X23_Y8_N16
\mux_out|sE[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sE\(1) = (\mux_out|sE~0_combout\ & ((\controller|MemRead~0_combout\ & ((\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(1)))) # (!\controller|MemRead~0_combout\ & (\ALU|mux8|o~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~4_combout\,
	datab => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(1),
	datac => \mux_out|sE~0_combout\,
	datad => \controller|MemRead~0_combout\,
	combout => \mux_out|sE\(1));

-- Location: LCCOMB_X27_Y9_N14
\mux_out|sF[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sF[1]~0_combout\ = (\ValueSelect[2]~input_o\ & (!\ALUcont|operation~1_combout\ & (!\ValueSelect[1]~input_o\ & \ValueSelect[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[2]~input_o\,
	datab => \ALUcont|operation~1_combout\,
	datac => \ValueSelect[1]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|sF[1]~0_combout\);

-- Location: LCCOMB_X27_Y8_N6
\mux_out|o~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~6_combout\ = (\regFile|Mux6~4_combout\ & ((\mux_out|sC~0_combout\) # ((\regFile|Mux14~4_combout\ & \mux_out|sD~0_combout\)))) # (!\regFile|Mux6~4_combout\ & (\regFile|Mux14~4_combout\ & ((\mux_out|sD~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux6~4_combout\,
	datab => \regFile|Mux14~4_combout\,
	datac => \mux_out|sC~0_combout\,
	datad => \mux_out|sD~0_combout\,
	combout => \mux_out|o~6_combout\);

-- Location: LCCOMB_X27_Y8_N8
\mux_out|o~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~7_combout\ = (\mux_out|sF[1]~0_combout\) # ((\mux_out|o~6_combout\) # ((!\mux_out|sA~0_combout\ & \PC|PCreg|gen_bits:1:bit_ff|int_q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|sA~0_combout\,
	datab => \mux_out|sF[1]~0_combout\,
	datac => \PC|PCreg|gen_bits:1:bit_ff|int_q~q\,
	datad => \mux_out|o~6_combout\,
	combout => \mux_out|o~7_combout\);

-- Location: LCCOMB_X23_Y8_N6
\mux_out|o~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~8_combout\ = (\mux_out|sE\(1)) # ((\mux_out|o~7_combout\) # ((\ALU|mux8|o~4_combout\ & \mux_out|sB~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~4_combout\,
	datab => \mux_out|sE\(1),
	datac => \mux_out|o~7_combout\,
	datad => \mux_out|sB~0_combout\,
	combout => \mux_out|o~8_combout\);

-- Location: LCCOMB_X27_Y9_N16
\mux_out|sF[2]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sF[2]~1_combout\ = (!\ValueSelect[1]~input_o\ & (\ALUcont|operation\(2) & (\ValueSelect[2]~input_o\ & \ValueSelect[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[1]~input_o\,
	datab => \ALUcont|operation\(2),
	datac => \ValueSelect[2]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|sF[2]~1_combout\);

-- Location: LCCOMB_X27_Y8_N10
\mux_out|o~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~9_combout\ = (\regFile|Mux13~4_combout\ & ((\mux_out|sD~0_combout\) # ((\regFile|Mux5~4_combout\ & \mux_out|sC~0_combout\)))) # (!\regFile|Mux13~4_combout\ & (\regFile|Mux5~4_combout\ & (\mux_out|sC~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux13~4_combout\,
	datab => \regFile|Mux5~4_combout\,
	datac => \mux_out|sC~0_combout\,
	datad => \mux_out|sD~0_combout\,
	combout => \mux_out|o~9_combout\);

-- Location: LCCOMB_X27_Y8_N2
\mux_out|o~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~10_combout\ = (\mux_out|sF[2]~1_combout\) # ((\mux_out|o~9_combout\) # ((!\mux_out|sA~0_combout\ & \PC|PCreg|gen_bits:2:bit_ff|int_q~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|sA~0_combout\,
	datab => \PC|PCreg|gen_bits:2:bit_ff|int_q~q\,
	datac => \mux_out|sF[2]~1_combout\,
	datad => \mux_out|o~9_combout\,
	combout => \mux_out|o~10_combout\);

-- Location: LCCOMB_X23_Y8_N4
\mux_out|sE[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sE\(2) = (\mux_out|sE~0_combout\ & ((\controller|MemRead~0_combout\ & ((\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(2)))) # (!\controller|MemRead~0_combout\ & (\ALU|mux8|o~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~6_combout\,
	datab => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(2),
	datac => \mux_out|sE~0_combout\,
	datad => \controller|MemRead~0_combout\,
	combout => \mux_out|sE\(2));

-- Location: LCCOMB_X23_Y8_N30
\mux_out|o~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~11_combout\ = (\mux_out|o~10_combout\) # ((\mux_out|sE\(2)) # ((\ALU|mux8|o~6_combout\ & \mux_out|sB~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~6_combout\,
	datab => \mux_out|o~10_combout\,
	datac => \mux_out|sE\(2),
	datad => \mux_out|sB~0_combout\,
	combout => \mux_out|o~11_combout\);

-- Location: LCCOMB_X27_Y8_N0
\mux_out|o~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~12_combout\ = (\regFile|Mux12~4_combout\ & ((\mux_out|sD~0_combout\) # ((\regFile|Mux4~4_combout\ & \mux_out|sC~0_combout\)))) # (!\regFile|Mux12~4_combout\ & (\regFile|Mux4~4_combout\ & (\mux_out|sC~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux12~4_combout\,
	datab => \regFile|Mux4~4_combout\,
	datac => \mux_out|sC~0_combout\,
	datad => \mux_out|sD~0_combout\,
	combout => \mux_out|o~12_combout\);

-- Location: LCCOMB_X27_Y8_N28
\mux_out|o~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~13_combout\ = (\mux_out|o~12_combout\) # ((!\mux_out|sA~0_combout\ & \PC|PCreg|gen_bits:3:bit_ff|int_q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|sA~0_combout\,
	datab => \mux_out|o~12_combout\,
	datad => \PC|PCreg|gen_bits:3:bit_ff|int_q~q\,
	combout => \mux_out|o~13_combout\);

-- Location: LCCOMB_X23_Y8_N12
\mux_out|sE[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sE\(3) = (\mux_out|sE~0_combout\ & ((\controller|MemRead~0_combout\ & ((\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(3)))) # (!\controller|MemRead~0_combout\ & (\ALU|mux8|o~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~8_combout\,
	datab => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(3),
	datac => \mux_out|sE~0_combout\,
	datad => \controller|MemRead~0_combout\,
	combout => \mux_out|sE\(3));

-- Location: LCCOMB_X23_Y8_N14
\mux_out|o~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~14_combout\ = (\mux_out|o~13_combout\) # ((\mux_out|sE\(3)) # ((\ALU|mux8|o~8_combout\ & \mux_out|sB~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~8_combout\,
	datab => \mux_out|sB~0_combout\,
	datac => \mux_out|o~13_combout\,
	datad => \mux_out|sE\(3),
	combout => \mux_out|o~14_combout\);

-- Location: LCCOMB_X23_Y8_N28
\mux_out|o~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~16_combout\ = (\ALU|mux8|o~10_combout\ & ((\mux_out|sB~0_combout\) # ((\writemux|o[4]~1_combout\ & \mux_out|sE~0_combout\)))) # (!\ALU|mux8|o~10_combout\ & (\writemux|o[4]~1_combout\ & (\mux_out|sE~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~10_combout\,
	datab => \writemux|o[4]~1_combout\,
	datac => \mux_out|sE~0_combout\,
	datad => \mux_out|sB~0_combout\,
	combout => \mux_out|o~16_combout\);

-- Location: LCCOMB_X23_Y9_N24
\mux_out|o~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~15_combout\ = (\regFile|Mux3~4_combout\ & ((\mux_out|sC~0_combout\) # ((\regFile|Mux11~4_combout\ & \mux_out|sD~0_combout\)))) # (!\regFile|Mux3~4_combout\ & (\regFile|Mux11~4_combout\ & ((\mux_out|sD~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux3~4_combout\,
	datab => \regFile|Mux11~4_combout\,
	datac => \mux_out|sC~0_combout\,
	datad => \mux_out|sD~0_combout\,
	combout => \mux_out|o~15_combout\);

-- Location: LCCOMB_X23_Y8_N26
\mux_out|o~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~17_combout\ = (\mux_out|o~16_combout\) # ((\mux_out|o~15_combout\) # ((\PC|PCreg|gen_bits:4:bit_ff|int_q~q\ & !\mux_out|sA~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \PC|PCreg|gen_bits:4:bit_ff|int_q~q\,
	datab => \mux_out|o~16_combout\,
	datac => \mux_out|o~15_combout\,
	datad => \mux_out|sA~0_combout\,
	combout => \mux_out|o~17_combout\);

-- Location: LCCOMB_X23_Y9_N22
\mux_out|o~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~18_combout\ = (\regFile|Mux2~4_combout\ & ((\mux_out|sC~0_combout\) # ((\mux_out|sD~0_combout\ & \regFile|Mux10~4_combout\)))) # (!\regFile|Mux2~4_combout\ & (\mux_out|sD~0_combout\ & ((\regFile|Mux10~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux2~4_combout\,
	datab => \mux_out|sD~0_combout\,
	datac => \mux_out|sC~0_combout\,
	datad => \regFile|Mux10~4_combout\,
	combout => \mux_out|o~18_combout\);

-- Location: LCCOMB_X27_Y9_N8
\mux_out|sA[5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sA\(5) = (!\ValueSelect[1]~input_o\ & (\PC|PCreg|gen_bits:5:bit_ff|int_q~q\ & (!\ValueSelect[2]~input_o\ & !\ValueSelect[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ValueSelect[1]~input_o\,
	datab => \PC|PCreg|gen_bits:5:bit_ff|int_q~q\,
	datac => \ValueSelect[2]~input_o\,
	datad => \ValueSelect[0]~input_o\,
	combout => \mux_out|sA\(5));

-- Location: LCCOMB_X23_Y8_N8
\mux_out|o~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~19_combout\ = (\mux_out|o~18_combout\) # ((\mux_out|sA\(5)) # ((\ALU|mux8|o~12_combout\ & \mux_out|sB~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|o~18_combout\,
	datab => \ALU|mux8|o~12_combout\,
	datac => \mux_out|sA\(5),
	datad => \mux_out|sB~0_combout\,
	combout => \mux_out|o~19_combout\);

-- Location: LCCOMB_X23_Y8_N22
\mux_out|o~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~20_combout\ = (\mux_out|o~19_combout\) # ((\mux_out|sE~0_combout\ & \writemux|o[5]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \mux_out|sE~0_combout\,
	datac => \writemux|o[5]~2_combout\,
	datad => \mux_out|o~19_combout\,
	combout => \mux_out|o~20_combout\);

-- Location: LCCOMB_X25_Y11_N0
\mux_out|sE[6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sE\(6) = (\mux_out|sE~0_combout\ & ((\controller|MemRead~0_combout\ & (\datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(6))) # (!\controller|MemRead~0_combout\ & ((\ALU|mux8|o~14_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \mux_out|sE~0_combout\,
	datab => \datamem|u_data_mem|sram|ram_block|auto_generated|q_a\(6),
	datac => \ALU|mux8|o~14_combout\,
	datad => \controller|MemRead~0_combout\,
	combout => \mux_out|sE\(6));

-- Location: LCCOMB_X25_Y12_N24
\mux_out|o~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~21_combout\ = (\regFile|Mux1~4_combout\ & ((\mux_out|sC~0_combout\) # ((\regFile|Mux9~4_combout\ & \mux_out|sD~0_combout\)))) # (!\regFile|Mux1~4_combout\ & (\regFile|Mux9~4_combout\ & ((\mux_out|sD~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux1~4_combout\,
	datab => \regFile|Mux9~4_combout\,
	datac => \mux_out|sC~0_combout\,
	datad => \mux_out|sD~0_combout\,
	combout => \mux_out|o~21_combout\);

-- Location: LCCOMB_X25_Y11_N18
\mux_out|o~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~22_combout\ = (\mux_out|o~21_combout\) # ((!\mux_out|sA~0_combout\ & \PC|PCreg|gen_bits:6:bit_ff|int_q~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \mux_out|sA~0_combout\,
	datac => \mux_out|o~21_combout\,
	datad => \PC|PCreg|gen_bits:6:bit_ff|int_q~q\,
	combout => \mux_out|o~22_combout\);

-- Location: LCCOMB_X27_Y11_N28
\mux_out|o~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~23_combout\ = (\mux_out|sE\(6)) # ((\mux_out|o~22_combout\) # ((\ALU|mux8|o~14_combout\ & \mux_out|sB~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~14_combout\,
	datab => \mux_out|sE\(6),
	datac => \mux_out|o~22_combout\,
	datad => \mux_out|sB~0_combout\,
	combout => \mux_out|o~23_combout\);

-- Location: LCCOMB_X23_Y9_N30
\mux_out|o~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~24_combout\ = (\regFile|Mux0~4_combout\ & ((\mux_out|sC~0_combout\) # ((\regFile|Mux8~4_combout\ & \mux_out|sD~0_combout\)))) # (!\regFile|Mux0~4_combout\ & (\regFile|Mux8~4_combout\ & ((\mux_out|sD~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \regFile|Mux0~4_combout\,
	datab => \regFile|Mux8~4_combout\,
	datac => \mux_out|sC~0_combout\,
	datad => \mux_out|sD~0_combout\,
	combout => \mux_out|o~24_combout\);

-- Location: LCCOMB_X23_Y8_N0
\mux_out|o~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~25_combout\ = (\mux_out|o~24_combout\) # ((\PC|PCreg|gen_bits:7:bit_ff|int_q~q\ & !\mux_out|sA~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \PC|PCreg|gen_bits:7:bit_ff|int_q~q\,
	datac => \mux_out|o~24_combout\,
	datad => \mux_out|sA~0_combout\,
	combout => \mux_out|o~25_combout\);

-- Location: LCCOMB_X24_Y8_N24
\mux_out|sB[7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|sB\(7) = (\mux_out|sB~0_combout\ & ((\ALU|mux8|o~15_combout\) # ((\ALU|adder_sub|gen_adders:7:fa|ha2|o_result~combout\ & !\ALUcont|operation~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~15_combout\,
	datab => \ALU|adder_sub|gen_adders:7:fa|ha2|o_result~combout\,
	datac => \ALUcont|operation~1_combout\,
	datad => \mux_out|sB~0_combout\,
	combout => \mux_out|sB\(7));

-- Location: LCCOMB_X23_Y8_N10
\mux_out|o~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \mux_out|o~26_combout\ = (\mux_out|o~25_combout\) # ((\mux_out|sB\(7)) # ((\writemux|o[7]~3_combout\ & \mux_out|sE~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \writemux|o[7]~3_combout\,
	datab => \mux_out|o~25_combout\,
	datac => \mux_out|sE~0_combout\,
	datad => \mux_out|sB\(7),
	combout => \mux_out|o~26_combout\);

-- Location: LCCOMB_X23_Y8_N20
\ALU|WideOr0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|WideOr0~0_combout\ = (\ALU|mux8|o~6_combout\) # ((\ALU|mux8|o~8_combout\) # (\ALU|mux8|o~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~6_combout\,
	datac => \ALU|mux8|o~8_combout\,
	datad => \ALU|mux8|o~2_combout\,
	combout => \ALU|WideOr0~0_combout\);

-- Location: LCCOMB_X24_Y8_N2
\ALU|WideOr0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|WideOr0~1_combout\ = (\ALU|mux8|o~10_combout\) # ((\ALU|mux8|o~12_combout\) # ((\ALU|mux8|o~4_combout\) # (\ALU|WideOr0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|mux8|o~10_combout\,
	datab => \ALU|mux8|o~12_combout\,
	datac => \ALU|mux8|o~4_combout\,
	datad => \ALU|WideOr0~0_combout\,
	combout => \ALU|WideOr0~1_combout\);

-- Location: LCCOMB_X23_Y8_N18
\ALU|WideOr0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ALU|WideOr0~combout\ = (\ALU|WideOr0~1_combout\) # ((\ALU|mux8|o~14_combout\) # (\ALU|mux8|o~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ALU|WideOr0~1_combout\,
	datab => \ALU|mux8|o~14_combout\,
	datad => \ALU|mux8|o~16_combout\,
	combout => \ALU|WideOr0~combout\);

-- Location: LCCOMB_X29_Y10_N24
\controller|Memwrite~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|Memwrite~2_combout\ = (\controller|Memwrite~0_combout\ & \instructions|u1|srom|rom_block|auto_generated|q_a\(31))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \controller|Memwrite~0_combout\,
	datad => \instructions|u1|srom|rom_block|auto_generated|q_a\(31),
	combout => \controller|Memwrite~2_combout\);

-- Location: LCCOMB_X28_Y10_N20
\controller|ALUOp[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \controller|ALUOp[0]~1_combout\ = (\instructions|u1|srom|rom_block|auto_generated|q_a\(28) & (!\instructions|u1|srom|rom_block|auto_generated|q_a\(27) & \controller|ALUOp[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instructions|u1|srom|rom_block|auto_generated|q_a\(28),
	datac => \instructions|u1|srom|rom_block|auto_generated|q_a\(27),
	datad => \controller|ALUOp[0]~0_combout\,
	combout => \controller|ALUOp[0]~1_combout\);

-- Location: UNVM_X0_Y11_N40
\~QUARTUS_CREATED_UNVM~\ : fiftyfivenm_unvm
-- pragma translate_off
GENERIC MAP (
	addr_range1_end_addr => -1,
	addr_range1_offset => -1,
	addr_range2_end_addr => -1,
	addr_range2_offset => -1,
	addr_range3_offset => -1,
	is_compressed_image => "false",
	is_dual_boot => "false",
	is_eram_skip => "false",
	max_ufm_valid_addr => -1,
	max_valid_addr => -1,
	min_ufm_valid_addr => -1,
	min_valid_addr => -1,
	part_name => "quartus_created_unvm",
	reserve_block => "true")
-- pragma translate_on
PORT MAP (
	nosc_ena => \~QUARTUS_CREATED_GND~I_combout\,
	xe_ye => \~QUARTUS_CREATED_GND~I_combout\,
	se => \~QUARTUS_CREATED_GND~I_combout\,
	busy => \~QUARTUS_CREATED_UNVM~~busy\);

-- Location: ADCBLOCK_X10_Y24_N0
\~QUARTUS_CREATED_ADC1~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 1,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC1~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC1~~eoc\);

ww_MuxOut(0) <= \MuxOut[0]~output_o\;

ww_MuxOut(1) <= \MuxOut[1]~output_o\;

ww_MuxOut(2) <= \MuxOut[2]~output_o\;

ww_MuxOut(3) <= \MuxOut[3]~output_o\;

ww_MuxOut(4) <= \MuxOut[4]~output_o\;

ww_MuxOut(5) <= \MuxOut[5]~output_o\;

ww_MuxOut(6) <= \MuxOut[6]~output_o\;

ww_MuxOut(7) <= \MuxOut[7]~output_o\;

ww_datawritten(0) <= \datawritten[0]~output_o\;

ww_datawritten(1) <= \datawritten[1]~output_o\;

ww_datawritten(2) <= \datawritten[2]~output_o\;

ww_datawritten(3) <= \datawritten[3]~output_o\;

ww_datawritten(4) <= \datawritten[4]~output_o\;

ww_datawritten(5) <= \datawritten[5]~output_o\;

ww_datawritten(6) <= \datawritten[6]~output_o\;

ww_datawritten(7) <= \datawritten[7]~output_o\;

ww_Instruction(0) <= \Instruction[0]~output_o\;

ww_Instruction(1) <= \Instruction[1]~output_o\;

ww_Instruction(2) <= \Instruction[2]~output_o\;

ww_Instruction(3) <= \Instruction[3]~output_o\;

ww_Instruction(4) <= \Instruction[4]~output_o\;

ww_Instruction(5) <= \Instruction[5]~output_o\;

ww_Instruction(6) <= \Instruction[6]~output_o\;

ww_Instruction(7) <= \Instruction[7]~output_o\;

ww_Instruction(8) <= \Instruction[8]~output_o\;

ww_Instruction(9) <= \Instruction[9]~output_o\;

ww_Instruction(10) <= \Instruction[10]~output_o\;

ww_Instruction(11) <= \Instruction[11]~output_o\;

ww_Instruction(12) <= \Instruction[12]~output_o\;

ww_Instruction(13) <= \Instruction[13]~output_o\;

ww_Instruction(14) <= \Instruction[14]~output_o\;

ww_Instruction(15) <= \Instruction[15]~output_o\;

ww_Instruction(16) <= \Instruction[16]~output_o\;

ww_Instruction(17) <= \Instruction[17]~output_o\;

ww_Instruction(18) <= \Instruction[18]~output_o\;

ww_Instruction(19) <= \Instruction[19]~output_o\;

ww_Instruction(20) <= \Instruction[20]~output_o\;

ww_Instruction(21) <= \Instruction[21]~output_o\;

ww_Instruction(22) <= \Instruction[22]~output_o\;

ww_Instruction(23) <= \Instruction[23]~output_o\;

ww_Instruction(24) <= \Instruction[24]~output_o\;

ww_Instruction(25) <= \Instruction[25]~output_o\;

ww_Instruction(26) <= \Instruction[26]~output_o\;

ww_Instruction(27) <= \Instruction[27]~output_o\;

ww_Instruction(28) <= \Instruction[28]~output_o\;

ww_Instruction(29) <= \Instruction[29]~output_o\;

ww_Instruction(30) <= \Instruction[30]~output_o\;

ww_Instruction(31) <= \Instruction[31]~output_o\;

ww_BranchOut <= \BranchOut~output_o\;

ww_ZeroOut <= \ZeroOut~output_o\;

ww_MemWriteOut <= \MemWriteOut~output_o\;

ww_RegWriteOut <= \RegWriteOut~output_o\;

ww_Memreadout <= \Memreadout~output_o\;

ww_MemtoRegout <= \MemtoRegout~output_o\;

ww_ALUsrcout <= \ALUsrcout~output_o\;

ww_ALUOpout(0) <= \ALUOpout[0]~output_o\;

ww_ALUOpout(1) <= \ALUOpout[1]~output_o\;
END structure;


