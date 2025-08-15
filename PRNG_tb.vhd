library ieee;
use ieee.std_logic_1164.all;

entity PRNG_tb is
end PRNG_tb;

architecture test of PRNG_tb is
  signal clk : std_logic := '0';
  signal rst_n : std_logic := '0';
  signal seed : std_logic_vector(9 downto 0) := "0010000010";
  signal load : std_logic := '0';
  signal Q : std_logic_vector(9 downto 0);
begin

  dut : entity work.PRNG
	port map (
	  clk,
  	  rst_n,
  	  seed,
  	  load,
  	  Q
  	  );

  clk <= not clk after 1 us;
  rst_n <= '0', '1' after 5 us;
  load <= '1', '0' after 7 us;

  process
  begin
  
    wait until(Q = "0010000010");

  end process;

end test;