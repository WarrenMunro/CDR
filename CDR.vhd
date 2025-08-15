library ieee;
use ieee.std_logic_1164.all;

entity CDR is
  port (
    ref_clk, rst_n, d_in : in std_logic;
    rx_clk_out, d_out : out std_logic
  );
end CDR;

architecture bhv of CDR is
  
  signal clk_early, clk_edge, clk_late, clk_late_ff, clk_qtr, clk_qtr_ff, rx_clk : std_logic;
  signal inc_rot, dec_rot, inc_det, dec_det : std_logic;
  signal clk_phase : std_logic_vector(7 downto 0);
  

  component ff is
  port(
    d, clk : in std_logic;
    Q : out std_logic
  );
  end component;

  component phase_generator is  
    port (
      clk, rst_n : in std_logic;
      clk_phase  : out std_logic_vector(7 downto 0)
    );
  end component;

  component phase_rotator is
    port (
      clk, rst_n, inc, dec : in std_logic;
      phases : in std_logic_vector(7 downto 0);
      clk_early, clk_edge, clk_late : out std_logic
    );
  end component;

  component phase_detector is
    port (
      d, clk_early, clk_edge, clk_late, rst_n : in std_logic;
      inc, dec : out std_logic
    );
  end component;

  component clock_divider is
    generic( n : integer := 4);
    port(
      clk, rst_n : in std_logic;
      div_clk : out std_logic
    );
  end component;

  component filter is
    port(
      clk, rst_n, inc_in, dec_in : in std_logic;
      inc_out, dec_out : out std_logic
    );
  end component;

begin

  generator : phase_generator 
    port map(
      clk       => ref_clk,
      rst_n     => rst_n,
      clk_phase => clk_phase
    );

  rotator : phase_rotator
    port map(
      clk       => clk_qtr_ff,
      rst_n     => rst_n,
      inc       => inc_rot,
      dec       => dec_rot,
      phases    => clk_phase,
      clk_early => clk_early, 
      clk_edge  => clk_edge,
      clk_late  => clk_late
    );

  detector : phase_detector
    port map(
      d         => d_in,
      clk_early => clk_early,
      clk_edge  => clk_edge,
      clk_late  => clk_late,
      rst_n     => rst_n,
      inc       => inc_det,
      dec       => dec_det 
    );

  clk_div : clock_divider
    generic map(N => 4)
    port map(
      clk     => ref_clk,
      rst_n   => rst_n,
      div_clk => clk_qtr
    );
							 
  detector_filter : filter
    port map(
      clk   => ref_clk,
      rst_n => rst_n,
      inc_in  => inc_det,
      dec_in  => dec_det,
      inc_out => inc_rot,
      dec_out => dec_rot
    );

  process (ref_clk) begin
    if rising_edge(ref_clk) then
      clk_late_ff <= clk_late;
      rx_clk      <= clk_late_ff;
      clk_qtr_ff  <= clk_qtr;
    end if;
  end process;

  rx_clk_out <= rx_clk;

  -- Clock output data to recovered RX clock
  process (rx_clk) begin
    if rising_edge(rx_clk) then
      d_out <= d_in;
    end if;
  end process;


end bhv;
