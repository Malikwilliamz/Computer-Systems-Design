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

	Begin
		--Instantiate the lpm_rom constant
	u_data_mem : lpm_ram_dq
    GENERIC MAP (
        lpm_width    => 8,
        lpm_widthad  => 8,
        lpm_numwords => 256,
		  lpm_indata   => "REGISTERED",   -- Data to be written is clocked
        lpm_address_control => "REGISTERED", -- Write address is clocked
        lpm_outdata  => "UNREGISTERED", -- Output Q is NOT clocked (Async Read)
        lpm_file     => "dataMemory.mif" -- Optional: initial data values
    )
    PORT MAP (
        data    => i_data_to_write,
        address => address,
        we      => i_write_enable,
        inclock => inclock,
        q       => q
    );
			
end rtl;