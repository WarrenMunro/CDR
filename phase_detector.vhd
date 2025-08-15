library ieee;
use ieee.std_logic_1164.all;

entity phase_detector is
  port (d, clk_early, clk_edge, clk_late, rst_n : in std_logic;
	inc, dec : out std_logic
  );
end ;

architecture bhv of phase_detector is

  signal early, edge, late, early_det, late_det, clk_late_n : std_logic;

begin

  process (clk_early, rst_n)
  begin
    if (rst_n = '0') then
      early <= '0';
    elsif (rising_edge(clk_early)) then
      early <= d;
    end if;
  end process;

  process (clk_edge, rst_n)
  begin
    if (rst_n = '0') then
      edge <= '0';
    elsif (rising_edge(clk_edge)) then
      edge <= d;
    end if;
  end process;

  process (clk_late, rst_n)
  begin
    if (rst_n = '0') then
      late <= '0';
      early_det <= '0';
      late_det  <= '0';
    elsif (rising_edge(clk_late)) then
      late <= d;
    elsif (falling_edge(clk_late)) then
      early_det <= early xor edge;
      late_det  <= late xor edge;
    end if;
  end process;

  inc <= early_det;
  dec <= late_det;
end bhv;
