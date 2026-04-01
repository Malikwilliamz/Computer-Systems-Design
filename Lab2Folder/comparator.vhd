library ieee;
Use ieee.std_logic_1164.ALL;
Use ieee.numeric_std.ALL;

Entity comparator is
    Port(
        a : in STD_LOGIC_VECTOR(4 downto 0);
        b : in STD_LOGIC_VECTOR(4 downto 0);
        equal : out STD_LOGIC
    );
end comparator;

Architecture rtl of comparator is
    Signal x: STD_LOGIC_VECTOR(4 downto 0);
begin
   x(0) <= a(0) xnor b(0);
   x(1) <= a(1) xnor b(1);
   x(2) <= a(2) xnor b(2);
   x(3) <= a(3) xnor b(3);
   x(4) <= a(4) xnor b(4);

   equal <= x(0) and x(1) and x(2) and x(3) and x(4);
   
end rtl;