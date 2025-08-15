library ieee;
use ieee.std_logic_1164.all;

entity phase_generator is
  port (
    clk, rst_n : in std_logic;
    clk_phase  : out std_logic_vector(7 downto 0)
  );
end ;

architecture bhv of phase_generator is
  signal phase : std_logic_vector(7 downto 0);
begin

  process (rst_n, clk)
  begin
    if (rst_n = '0') then
      phase <= "00000001";
    elsif (rising_edge(clk)) then
      phase <= phase(6 downto 0) & phase(7);
    end if;

    clk_phase <= phase;
  end process;

end bhv;
