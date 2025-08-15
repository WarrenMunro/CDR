library ieee;
use ieee.std_logic_1164.all;

entity PRNG is
  port (
  clk   : in std_logic;
  rst_n : in std_logic;
  seed  : in std_logic_vector(9 downto 0);
  load  : in std_logic;
  Q     : out std_logic_vector(9 downto 0)
  );
end PRNG;

architecture bhv of PRNG is
  signal reg : std_logic_vector(9 downto 0);
begin
  process (rst_n, clk)
  begin
    if (rst_n = '0' ) then
      reg <= (others=>'0');
    elsif (clk'event and clk='1') then
      if (load='1') then
        reg <= seed;
      else
        reg <= reg(8 downto 0) & (reg(2) xor reg(4) xor reg(5) xor reg(7) xor reg(9));
      end if;
    end if;
  end process;

  Q <= reg;

end bhv;
