library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_misc.all;

entity filter is
  port(
    clk, rst_n, inc_in, dec_in : in std_logic;
    inc_out, dec_out : out std_logic
  );
end filter;


architecture bhv of filter is

signal inc_reg, dec_reg : std_logic_vector (3 downto 0);

begin

  inc_out <= OR_REDUCE(inc_reg);
  dec_out <= OR_REDUCE(dec_reg);
	
  process(clk, rst_n)
  begin
    --update registers on positive clock edge
    if (rst_n = '0') then
      inc_reg <= (others=>'0');
      dec_reg <= (others=>'0');
    elsif (rising_edge(clk)) then
      inc_reg(0) <= inc_in;
      inc_reg(3 downto 1) <= inc_reg(2 downto 0);

      dec_reg(0) <= dec_in;
      dec_reg(3 downto 1) <= dec_reg(2 downto 0);
    end if;
  end process;
end bhv;
