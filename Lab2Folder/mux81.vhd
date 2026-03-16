LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY mux81SingleCycleProc IS
  GENERIC(
    G_WIDTH : integer := 32  -- Default to 32 bits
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
  SIGNAL int_o : STD_LOGIC_VECTOR(G_WIDTH-1 DOWNTO 0);
BEGIN
  -- Concurrent bitwise logic expanded by the compiler for G_WIDTH
  int_o <= (not i_s2 and not i_s1 and not i_s0 and i_A) or
           (not i_s2 and not i_s1 and     i_s0 and i_B) or
           (not i_s2 and     i_s1 and not i_s0 and i_C) or
           (not i_s2 and     i_s1 and     i_s0 and i_D) or
           (    i_s2 and not i_s1 and not i_s0 and i_E) or
           (    i_s2 and not i_s1 and     i_s0 and i_F) or
           (    i_s2 and     i_s1 and not i_s0 and i_G) or
           (    i_s2 and     i_s1 and     i_s0 and i_H);

  -- Output Driver
  o <= int_o;
END rtl;
