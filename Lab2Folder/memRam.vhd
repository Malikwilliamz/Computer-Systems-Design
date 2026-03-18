LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.CEG3155_essentials_pkg.all;

Entity memRam is
	PORT(
			i_resetbar : IN STD_LOGIC;
		   address : IN STD_logic_vector(7 downto 0);
			i_data_to_write : IN STD_logic_vector(7 downto 0);
			i_write_enable : IN STD_LOGIC;
			i_read_enable : IN STD_LOGIC;
			
			
			inclock : IN STD_LOGIC;
			q		  : OUT STD_logic_vector(7 downto 0)
		);
		
end;



Architecture rtl of memRam is
    type regArray is array(0 to 7) of std_logic_vector(7 downto 0); -- Adjusted to 256 for 8-bit address
    signal registers : regArray := (
        0      => x"55",
        1      => x"AA",
        others => (others => '0')
    );
Begin
    -- 1. ASYNCHRONOUS READ (Combinational)
    -- This is what MIPS Single-Cycle needs!
    q <= registers(to_integer(unsigned(address))) when (i_read_enable = '1') else (others => '0');

    -- 2. SYNCHRONOUS WRITE (Clocked)
    process(inclock, i_resetbar)
    begin
        if i_resetbar = '0' then
            -- Note: Resetting a whole RAM array is hardware-heavy. 
            -- Usually, we just let the initial values handle the "reset" state.
        elsif rising_edge(inclock) then
            if i_write_enable = '1' then
                registers(to_integer(unsigned(address))) <= i_data_to_write;
            end if;
        end if;
    end process;

end rtl;

	
	