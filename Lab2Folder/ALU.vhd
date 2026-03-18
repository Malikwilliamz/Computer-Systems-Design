LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;
use ieee.std_logic_misc.all;

ENTITY ALU IS
    GENERIC(N : INTEGER := 8);
    PORT(
        i_a      : IN  std_logic_vector(N-1 downto 0);
        i_b      : IN  std_logic_vector(N-1 downto 0);
		  i_operation : IN STD_logic_vector(2 downto 0);
		  
		  addbar : OUT STD_LOGIC;
        o_result : OUT std_logic_vector(N-1 downto 0);
		  zeroflag : OUT std_logic
    );
END ALU;

ARCHITECTURE rtl OF ALU IS

    SIGNAL int_result   : std_logic_vector(N-1 downto 0);
	 Signal notzero : std_logic;
	 signal  int_anded, int_ord, int_resultaddsub : std_LOGIC_vector(N-1 downto 0);
	 SIGNAL  int_addbar : std_LOGIC;

	COMPONENT mux81SingleCycleProc Is
		 GENERIC(
            G_WIDTH : integer := 8 -- This is just a default
        );
		  PORT(
		    
			 i_A, i_B, i_C, i_D : IN STD_LOGIC_vector(G_WIDTH-1 downto 0);
			 i_E, i_F, i_G, i_H : IN STD_LOGIC_vector(G_WIDTH-1 downto 0);
			 i_s0               : IN STD_LOGIC;
			 i_s1               : IN STD_LOGIC;
			 i_s2               : IN STD_LOGIC;
			 o                  : OUT STD_LOGIC_vector(G_WIDTH-1 downto 0)
		  );
	  END COMPONENT;

BEGIN
	

    mux8 : mux81SingleCycleProc
		GENERIC MAP(
            G_WIDTH => 8 
        )
		PORT MAP(
			i_A => int_anded ,
			i_B => int_ord,
			i_C => int_resultaddsub,
			i_D => (others => '0'),
			i_E => (others => '0'),
			i_F => (others => '0'),
			i_G => int_resultaddsub,
			i_H => (others => '0'),
			i_s0 => i_operation(0),
			i_s1 => i_operation(1),
			i_s2 => i_operation(2),
			o => int_result
			
		);
		
	

---Chooses whether to add or subtract	
	adder_subsel : mux21
	
		PORT MAP(
			i_A => '0',
			i_B => '1',
			i_s => i_operation(2),
			o => int_addbar
			);
		
	 adder_sub : Entity work.addALU(rtl)
	 GENERIC MAP(N  => 8)
		 PORT MAP(
			i_a => i_a,
			i_b => i_b,
			i_carry => '0',
			i_addbar => int_addbar,
			o_result => int_resultaddsub
			);
		
	int_anded <= i_a and i_b;
	int_ord <= i_a or i_b;
 
    --------------------------------------------------------------------
    -- Outputs
    --------------------------------------------------------------------
    
	 zeroflag <= nor_reduce(int_result);
	 o_result <= int_result;
	 addbar <= int_addbar;
	 
END rtl;