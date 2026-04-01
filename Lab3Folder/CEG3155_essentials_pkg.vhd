LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;

-- ========================================================
-- PACKAGE DECLARATION
-- ========================================================
PACKAGE CEG3155_essentials_pkg IS

  -- Clock period constant for testbenches
  CONSTANT clk_period : TIME := 10 ns;

  -- D Flip-Flop with Asynchronous Reset and Enable
  COMPONENT dFFar_EN
    PORT(
      i_d        : IN  STD_LOGIC;
      i_resetBar : IN  STD_LOGIC;
      i_clk      : IN  STD_LOGIC;
      i_en       : IN  STD_LOGIC;
      o_q        : OUT STD_LOGIC;
      o_qBar     : OUT STD_LOGIC
    );
  END COMPONENT;

  -- D Flip-Flop with Asynchronous Set and Enable
  COMPONENT dFFas_EN
    PORT(
      i_d        : IN  STD_LOGIC;
      i_setBar   : IN  STD_LOGIC;
      i_clk      : IN  STD_LOGIC;
      i_en       : IN  STD_LOGIC;
      o_q        : OUT STD_LOGIC;
      o_qBar     : OUT STD_LOGIC
    );
  END COMPONENT;
  
  --Proff dff
  COMPONENT enarDFF_2
	 PORT(
		i_resetbar : IN STD_LOGIC;
		i_d 			: IN STD_LOGIC;
		i_enable 	: IN STD_LOGIC;
		i_clock		: IN STD_LOGIC;
		o_q			: OUT STD_LOGIC;
		o_qbar		: OUT STD_LOGIC
	 );
	END COMPONENT;
	 
  
  -- 2 by 1 Multiplexer
  COMPONENT mux21
    PORT(
      i_A       : IN STD_LOGIC;
      i_B       : IN STD_LOGIC;
      i_s       : IN STD_LOGIC;
      o         : OUT STD_LOGIC
    );
  END COMPONENT;
  
  -- 4 by 1 Multiplexer
  COMPONENT mux41
    PORT(
      i_A       : IN STD_LOGIC;
      i_B       : IN STD_LOGIC;
      i_C       : IN STD_LOGIC;
      i_D       : IN STD_LOGIC;
      i_s1      : IN STD_LOGIC;
      i_s0      : IN STD_LOGIC;
      o         : OUT STD_LOGIC
    );
  END COMPONENT;
  
  --4 bit adder
    COMPONENT fourbitadder
     port (
		i_a      : IN  std_logic_vector(3 downto 0);
		i_b      : IN  std_logic_vector(3 downto 0);
		i_carry  : IN  std_logic;
		i_addbar : IN  std_logic;
		o_result : OUT std_logic_vector(3 downto 0);
		o_carry  : OUT std_logic
	  );
    END COMPONENT;
	 
	 
	 COMPONENT halfadder
		 PORT(i_a : IN std_logic;
				i_b : IN std_logic;
				o_carry : OUT std_logic;
				o_result : OUT std_logic
	     );
	
	END COMPONENT;
	 
    COMPONENT fulladder
        PORT(
            i_a      : IN  std_logic;
            i_b      : IN  std_logic;
            i_addbar : IN  std_logic;
            i_carry  : IN  std_logic;
            o_carry  : OUT std_logic;
            o_result : OUT std_logic
        );
    END COMPONENT;
	 
	 COMPONENT onebitcomparator
        PORT(
            i_GTPrevious : IN  std_logic;
            i_LTPrevious : IN  std_logic;
            i_Ai         : IN  std_logic;
            i_Bi         : IN  std_logic;
            o_GT         : OUT std_logic;
            o_LT         : OUT std_logic
        );
    END COMPONENT;
	 

			 

  
END PACKAGE CEG3155_essentials_pkg;

-- ========================================================
-- PACKAGE BODY
-- ========================================================
PACKAGE BODY CEG3155_essentials_pkg IS
END PACKAGE BODY CEG3155_essentials_pkg;

