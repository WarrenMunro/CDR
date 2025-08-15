library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter is
  generic(N : integer := 3);
  port (
    clk, rst_n, inc, dec : in std_logic;
    c_out : out std_logic_vector(N-1 downto 0)     
  );
end counter;

architecture bhv of counter is
  signal count : unsigned(N-1 downto 0);
begin

  c_out <= std_logic_vector(count);

  process (rst_n, clk)
  begin
    if (rst_n = '0') then
      count <= (others=>'0');
    elsif (rising_edge(clk)) then
      if (inc = '1' and dec = '1') then
	-- do nothing
      elsif (inc = '1') then
        count <= count + 1;
      elsif (dec = '1') then
        count <= count - 1;
      end if;
    end if;
  end process;

end bhv;
