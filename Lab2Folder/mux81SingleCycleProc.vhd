LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY mux81SingleCycleProc IS
  GENERIC(
    G_WIDTH : integer := 8  -- Default to 32 bits
  );
  PORT(
    -- Inputs are now vectors of size G_WIDTH
	  
    i_A, i_B, i_C, i_D : IN STD_LOGIC_VECTOR(G_WIDTH-1 DOWNTO 0);
    i_E, i_F, i_G, i_H : IN STD_LOGIC_VECTOR(G_WIDTH-1 DOWNTO 0);
    -- Select lines remain single bits
    i_s0               : IN STD_LOGIC;
    i_s1               : IN STD_LOGIC;
    i_s2               : IN STD_LOGIC;
    o                  : OUT STD_LOGIC_VECTOR(G_WIDTH-1 DOWNTO 0)
  );
END mux81SingleCycleProc;

ARCHITECTURE rtl OF mux81SingleCycleProc IS
    -- Intermediate signals to represent the "And-Plane" of the MUX
    SIGNAL sA, sB, sC, sD, sE, sF, sG, sH : STD_LOGIC_VECTOR(G_WIDTH-1 DOWNTO 0);
BEGIN

    -- Generate the 32-bit masks for each input branch
    -- This replicates the 1-bit select logic across all 32 bits
    sA <= i_A AND (G_WIDTH-1 DOWNTO 0 => (not i_s2 and not i_s1 and not i_s0));
    sB <= i_B AND (G_WIDTH-1 DOWNTO 0 => (not i_s2 and not i_s1 and     i_s0));
    sC <= i_C AND (G_WIDTH-1 DOWNTO 0 => (not i_s2 and     i_s1 and not i_s0));
    sD <= i_D AND (G_WIDTH-1 DOWNTO 0 => (not i_s2 and     i_s1 and     i_s0));
    sE <= i_E AND (G_WIDTH-1 DOWNTO 0 => (    i_s2 and not i_s1 and not i_s0));
    sF <= i_F AND (G_WIDTH-1 DOWNTO 0 => (    i_s2 and not i_s1 and     i_s0));
    sG <= i_G AND (G_WIDTH-1 DOWNTO 0 => (    i_s2 and     i_s1 and not i_s0));
    sH <= i_H AND (G_WIDTH-1 DOWNTO 0 => (    i_s2 and     i_s1 and     i_s0));

    -- The "Or-Plane" combines all the branches
    o <= sA OR sB OR sC OR sD OR sE OR sF OR sG OR sH;

END rtl;

