LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;

ENTITY regN IS
    GENERIC(N : INTEGER := 8);
    PORT(
        i_resetBar : IN STD_LOGIC;
        i_enable    : IN STD_LOGIC; 
        i_clock    : IN STD_LOGIC;
        i_Value    : IN STD_LOGIC_VECTOR(N-1 downto 0);
        o_Value    : OUT STD_LOGIC_VECTOR(N-1 downto 0)
    );
END regN;

Architecture rtl of regN is
    SIGNAL int_Value : STD_LOGIC_VECTOR(N-1 downto 0);


	Begin
	
	gen_bits : FOR i IN 0 TO N-1 GENERATE
        bit_ff : enardFF_2
            PORT MAP(
                i_enable => i_enable,
                i_resetBar => i_resetBar,
                i_d => i_Value(i),
                i_clock => i_clock,
                o_q => int_Value(i),
                o_qBar => OPEN
            );

    END GENERATE;
	 
	  o_Value <= int_Value;
	 
end rtl;
