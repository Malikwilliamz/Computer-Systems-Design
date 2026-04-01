library Ieee;
use Ieee.Std_Logic_1164.All;
use Ieee.Numeric_Std.All;   

Entity hazard_Dectection_Unit is
    Port ( 
        
        ID_EX_MemRead : in STD_LOGIC;
        ID_EX_RegisterRt : in STD_LOGIC_VECTOR(4 downto 0);
        IF_ID_RegisterRs : in STD_LOGIC_VECTOR(4 downto 0);
        IF_ID_RegisterRt : in STD_LOGIC_VECTOR(4 downto 0);

        PCWrite : out STD_LOGIC;
        IF_ID_Write : out STD_LOGIC;
        stall : out STD_LOGIC
    );
end hazard_Dectection_Unit;

Architecture rtl of hazard_Dectection_Unit is
begin

    component comparator is
        port(
            a : in STD_LOGIC_VECTOR(4 downto 0);
            b : in STD_LOGIC_VECTOR(4 downto 0);
            equal : out STD_LOGIC
        );
    end component;
    
    signal line_1 : STD_LOGIC;
    signal line_2 : STD_LOGIC;
    
    begin

       U1: comparator port map (a => IF_ID_RegisterRs, b => ID_EX_RegisterRt, equal => line_1);
       U2: comparator port map (a => IF_ID_RegisterRt, b => ID_EX_RegisterRt, equal => line_2);


       stall <= ID_EX_MemRead and (line_1 or line_2);
       PCWrite <= not(stall);
       IF_ID_Write <= not(stall);

end rtl;