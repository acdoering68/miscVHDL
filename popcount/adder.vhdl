library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder is 
  generic(size :integer := 1);
  port(a,b :  in std_logic_vector(size-1 downto 0);
       s : out std_logic_vector(size-1 downto 0));
end entity adder;

library IEEE;
use IEEE.numeric_std.ALL;

architecture simple of adder is 

begin 

s <= std_logic_vector(UNSIGNED(a) + UNSIGNED(b));
end architecture simple;