Library ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

Entity ForwardingUnit is 
    PORT(
            EX_MEM_RegWrite : IN STD_LOGIC;
            MEM_WB_RegWrite : IN STD_LOGIC;
            EX_MEM_RegisterRd : IN STD_LOGIC_VECTOR(4 downto 0);
            MEM_WB_RegisterRd : IN STD_LOGIC_VECTOR(4 downto 0);
            ID_EX_RegisterRs : IN STD_LOGIC_VECTOR(4 downto 0);
            ID_EX_RegisterRt : IN STD_LOGIC_VECTOR(4 downto 0);

            ForwardA : OUT STD_LOGIC_VECTOR(1 downto 0);
            ForwardB : OUT STD_LOGIC_VECTOR(1 downto 0)
    );
end ForwardingUnit;

Architecture rtl of ForwardingUnit is

    signal line_1 : STD_LOGIC;
    signal line_2 : STD_LOGIC;
    signal line_3 : STD_LOGIC;
    signal line_4 : STD_LOGIC;
    signal line_5 : STD_LOGIC;
    signal line_6 : STD_LOGIC;


    component comparator is
        port(
            a : in STD_LOGIC_VECTOR(4 downto 0);
            b : in STD_LOGIC_VECTOR(4 downto 0);
            equal : out STD_LOGIC
        );
    end component;

BEGIN

 comp1 : comparator port map (
    a => EX_MEM_RegisterRd,
    b => (others => '0'),
    equal => line_1
 );

 comp2 : comparator port map (
    a => EX_MEM_RegisterRd,
    b => ID_EX_RegisterRs,
    equal => line_2
 );

 comp3 : comparator port map (
    a => EX_MEM_RegisterRd,
    b => ID_EX_RegisterRt,
    equal => line_3
 );

 comp4 : comparator port map (
        a => MEM_WB_RegisterRd,
        b => (others => '0'),
        equal => line_4
    );

 comp5 : comparator port map (
        a => MEM_WB_RegisterRd,
        b => ID_EX_RegisterRs,
        equal => line_5
    );

 comp6 : comparator port map (
        a => MEM_WB_RegisterRd,
        b => ID_EX_RegisterRt,
        equal => line_6
    );

    ForwardA(1) <= not(line_1) and EX_MEM_RegWrite and line_2;
    ForwardB(1) <= not(line_1) and EX_MEM_RegWrite and line_3;
    ForwardA(0) <= not(line_4) and MEM_WB_RegWrite and line_5 and not( not(line_1) and EX_MEM_RegWrite and line_2);
    ForwardB(0) <= not(line_4) and MEM_WB_RegWrite and line_6 and not( not(line_1) and EX_MEM_RegWrite and line_3);

END rtl;