-- 1. Declare the LPM Library
LIBRARY ieee;
USE ieee.std_logic_1164.all;
LIBRARY lpm;
USE lpm.lpm_components.all;

Entity Instructionrom is 
	PORT(
			address : IN STD_logic_vector(7 downto 0);
			inclock : IN STD_LOGIC;
			q		  : OUT STD_logic_vector(31 downto 0)
	);
end Instructionrom;

Architecture rtl of Instructionrom is

	Begin
		--Instantiate the lpm_rom constant
		u1 : lpm_rom
			GENERIC MAP(
				LPM_WIDTH => 32,
				LPM_WIDTHAD => 8,
				LPM_NUMWORDS => 256,
				LPM_ADDRESS_CONTROL => "REGISTERED",
				LPM_OUTDATA => "UNREGISTERED",
				LPM_FILE => "instructionMemory.mif",
				LPM_TYPE => "LPM_ROM"
			)
			PORT MAP(
				address => address,
				inclock => inclock,
				q => q
			);
			
end rtl;