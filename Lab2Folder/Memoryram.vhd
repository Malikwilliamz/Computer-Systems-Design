-- 1. Declare the LPM Library
LIBRARY ieee;
USE ieee.std_logic_1164.all;
LIBRARY lpm;
USE lpm.lpm_components.all;

Entity Memoryram is 
	PORT(
			address : IN STD_logic_vector(7 downto 0);
			i_data_to_write : IN STD_logic_vector(7 downto 0);
			i_write_enable : IN STD_LOGIC;
			
			
			inclock : IN STD_LOGIC;
			q		  : OUT STD_logic_vector(7 downto 0)
	);
end Memoryram;

Architecture rtl of Memoryram is
    signal g_write_enable : std_logic;
Begin
    -- Create a gated write signal: only write when clock is HIGH and enable is HIGH
    -- This mimics the "synchronous" write without needing a clock port on the RAM

    u_data_mem : lpm_ram_dq
    GENERIC MAP (
        lpm_width           => 8,
        lpm_widthad         => 8,
        lpm_numwords        => 256,
        lpm_indata          => "REGISTERED", -- Change to UNREGISTERED
        lpm_address_control => "REGISTERED", -- Keep UNREGISTERED
        lpm_outdata         => "UNREGISTERED", -- Keep UNREGISTERED
        lpm_file            => "dataMemory.mif"
    )
    PORT MAP (
        data    => i_data_to_write,
        address => address,
        we      => i_write_enable, -- Use our gated signal here
		  inclock => inclock,
        q       => q
    );
end rtl;
