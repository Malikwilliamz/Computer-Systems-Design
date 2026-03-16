LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;

Entity thirty2_2x1 is 
	Generic(N : INTEGER:=4; NN : INTEGER:=8);
	PORT(

	i_a, i_b : IN STD_LOGIC_VECTOR(NN-1 downto 0);
	i_sel : IN STD_LOGIC ;
	o_y : OUT STD_LOGIC_VECTOR(NN-1 downto 0));
	
end thirty2_2x1;
	
Architecture rtl OF thirty2_2x1 is 
	Signal int_a, int_b: STD_LOGIC_VECTOR(NN-1 downto 0);
	
	BEGIN
	gen_mux21 : FOR i in 0 to NN-1 GENERATE
		mux21s : mux21
			port map(
				i_A	=> i_a(i),
				i_B	=> i_b(i),
				i_s => i_sel,
				o	=> o_y(i));
	END GENERATE;
end rtl;	
	