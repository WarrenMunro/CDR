library ieee;
use ieee.std_logic_1164.all;

entity phase_rotator is
  port (
    clk, rst_n, inc, dec : in std_logic;
    phases : in std_logic_vector(7 downto 0);
    clk_early, clk_edge, clk_late : out std_logic
  );
end ;

architecture bhv of phase_rotator is

  signal count : std_logic_vector(2 downto 0);
  signal phases_early, phases_late : std_logic_vector(7 downto 0);

  component counter is
    generic(N : integer := 3);
    port(
      clk, rst_n, inc, dec : in std_logic;
      c_out : out std_logic_vector(N-1 downto 0)     
    );
  end component;

  component mux_8to1 is
    port(
      d   : in std_logic_vector(7 downto 0);
      sel : in std_logic_vector(2 downto 0);
      y   : out std_logic
  );
  end component;

begin

  phase_pos : counter
  generic map(N => 3)
  port map(
    clk   => clk,
    rst_n => rst_n,
    inc   => inc,
    dec   => dec,
    c_out => count
  );


  phases_early(7 downto 2) <= phases(5 downto 0);
  phases_early(1 downto 0) <= phases(7 downto 6);

  early_mux : mux_8to1
  port map(
    d   => phases_early,
    sel => count,
    y   => clk_early
  );

  edge_mux : mux_8to1
  port map(
    d   => phases,
    sel => count,
    y   => clk_edge
  );


  phases_late(7 downto 6) <= phases(1 downto 0);
  phases_late(5 downto 0) <= phases(7 downto 2);

  late_mux : mux_8to1
  port map(
    d   => phases_late,
    sel => count,
    y   => clk_late
  );

end bhv;
