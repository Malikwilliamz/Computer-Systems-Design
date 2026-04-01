LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY tb_ForwardingUnit IS
END tb_ForwardingUnit;

ARCHITECTURE behavior OF tb_ForwardingUnit IS

    -- Component Declaration
    COMPONENT ForwardingUnit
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
    END COMPONENT;

    -- Signals
    signal EX_MEM_RegWrite : STD_LOGIC := '0';
    signal MEM_WB_RegWrite : STD_LOGIC := '0';
    signal EX_MEM_RegisterRd : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal MEM_WB_RegisterRd : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal ID_EX_RegisterRs : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal ID_EX_RegisterRt : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');

    signal ForwardA : STD_LOGIC_VECTOR(1 downto 0);
    signal ForwardB : STD_LOGIC_VECTOR(1 downto 0);

BEGIN

    -- Instantiate DUT
    uut: ForwardingUnit
        PORT MAP (
            EX_MEM_RegWrite => EX_MEM_RegWrite,
            MEM_WB_RegWrite => MEM_WB_RegWrite,
            EX_MEM_RegisterRd => EX_MEM_RegisterRd,
            MEM_WB_RegisterRd => MEM_WB_RegisterRd,
            ID_EX_RegisterRs => ID_EX_RegisterRs,
            ID_EX_RegisterRt => ID_EX_RegisterRt,
            ForwardA => ForwardA,
            ForwardB => ForwardB
        );

    -- Stimulus process
    stim_proc: process
    begin

        -- =========================
        -- Test 1: No forwarding
        -- =========================
        EX_MEM_RegWrite <= '0';
        MEM_WB_RegWrite <= '0';
        wait for 10 ns;

        -- =========================
        -- Test 2: EX hazard (ForwardA = "10")
        -- =========================
        EX_MEM_RegWrite <= '1';
        EX_MEM_RegisterRd <= "00101";
        ID_EX_RegisterRs <= "00101";
        wait for 10 ns;

        -- =========================
        -- Test 3: EX hazard (ForwardB = "10")
        -- =========================
        ID_EX_RegisterRs <= "00000";
        ID_EX_RegisterRt <= "00101";
        wait for 10 ns;

        -- =========================
        -- Test 4: MEM hazard (ForwardA = "01")
        -- =========================
        EX_MEM_RegWrite <= '0';
        MEM_WB_RegWrite <= '1';
        MEM_WB_RegisterRd <= "00011";
        ID_EX_RegisterRs <= "00011";
        wait for 10 ns;

        -- =========================
        -- Test 5: MEM hazard (ForwardB = "01")
        -- =========================
        ID_EX_RegisterRs <= "00000";
        ID_EX_RegisterRt <= "00011";
        wait for 10 ns;

        -- =========================
        -- Test 6: Priority check (EX overrides MEM)
        -- =========================
        EX_MEM_RegWrite <= '1';
        MEM_WB_RegWrite <= '1';
        EX_MEM_RegisterRd <= "00110";
        MEM_WB_RegisterRd <= "00110";
        ID_EX_RegisterRs <= "00110";
        wait for 10 ns;

        -- =========================
        -- Test 7: Zero register (should NOT forward)
        -- =========================
        EX_MEM_RegisterRd <= "00000";
        ID_EX_RegisterRs <= "00000";
        wait for 10 ns;

        -- End simulation
        wait;

    end process;

END behavior;