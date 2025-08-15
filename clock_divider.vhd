library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clock_divider is
  generic( n : integer := 4);
  port(
    clk, rst_n : in std_logic;
    div_clk : out std_logic
  );
end clock_divider;


architecture bhv of clock_divider is

signal count : integer range 0 to n-1;

begin 
  process(clk, rst_n)
  begin
    if rst_n = '0' then
      count <= 0;
    elsif(rising_edge(clk)) then
      if(count = 3) then
        div_clk <= '1';
        count <= 0;
      else
        count <= count + 1;
        div_clk <= '0';
      end if;
    end if;
  end process;

end bhv;
