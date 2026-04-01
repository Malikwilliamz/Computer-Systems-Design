LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY mux21SingleCycleProc IS
  GENERIC(
    G_WIDTH : integer := 32  -- Default width is 32 bits
  );
  PORT(
    i_A     : IN  STD_LOGIC_VECTOR(G_WIDTH-1 DOWNTO 0);
    i_B     : IN  STD_LOGIC_VECTOR(G_WIDTH-1 DOWNTO 0);
    i_sel   : IN  STD_LOGIC;
    o       : OUT STD_LOGIC_VECTOR(G_WIDTH-1 DOWNTO 0)
  );
END mux21SingleCycleProc;

ARCHITECTURE rtl OF mux21SingleCycleProc IS
BEGIN
  -- Single-line concurrent assignment
  -- If i_sel is '0', output is A. If '1', output is B.
  o <= i_A WHEN (i_sel = '0') ELSE i_B;
  
END rtl;
