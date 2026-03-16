library ieee;
use ieee.std_logic_1164.all;

entity Nbitcomparator is
    generic(
        N : integer := 4   -- width of comparator (default 4 bits)
    );
    port(
        i_Ai : in  std_logic_vector(N-1 downto 0);
        i_Bi : in  std_logic_vector(N-1 downto 0);
        o_GT : out std_logic;
        o_LT : out std_logic;
        o_EQ : out std_logic
    );
end entity;

architecture structural of Nbitcomparator is

    -- internal signals for the chained GT/LT results
    signal int_GT : std_logic_vector(N downto 0);
    signal int_LT : std_logic_vector(N downto 0);

    component onebitcomparator
        port(
            i_GTPrevious : in  std_logic;
            i_LTPrevious : in  std_logic;
            i_Ai         : in  std_logic;
            i_Bi         : in  std_logic;
            o_GT         : out std_logic;
            o_LT         : out std_logic
        );
    end component;

begin

    --------------------------------------------------------------------
    -- The MSB is compared first, so we seed the chain with 0,0
    --------------------------------------------------------------------
    int_GT(N) <= '0';
    int_LT(N) <= '0';

    --------------------------------------------------------------------
    -- Generate chain: MSB â†’ LSB
    --------------------------------------------------------------------
    gen_comparators : for i in N-1 downto 0 generate
        comp_i : onebitcomparator
            port map(
                i_GTPrevious => int_GT(i+1),
                i_LTPrevious => int_LT(i+1),
                i_Ai         => i_Ai(i),
                i_Bi         => i_Bi(i),
                o_GT         => int_GT(i),
                o_LT         => int_LT(i)
            );
    end generate;

    --------------------------------------------------------------------
    -- Final outputs come from the LSB comparator in the chain
    --------------------------------------------------------------------
    o_GT <= int_GT(0);
    o_LT <= int_LT(0);
    o_EQ <= int_GT(0) nor int_LT(0);

end ;
