library ieee;
use ieee.std_logic_1164.all;

entity CDR_tb is
end CDR_tb;

architecture test of CDR_tb is
  signal ref_clk : std_logic := '0';
  signal rst_n : std_logic := '0';

  --PRNG signals
  signal tx_clk : std_logic := '0';
  signal prng_rst_n : std_logic := '0';
  signal seed : std_logic_vector(9 downto 0) := "0010000010";
  signal load : std_logic := '0';
  signal prng_out : std_logic_vector(9 downto 0);

  --CDR signals
  signal d_in : std_logic := '0';
  signal rx_clk : std_logic := '0';
  signal d_out   : std_logic := '0';

  component PRNG is
    port (
      clk, rst_n, load : in std_logic;
      seed : in std_logic_vector(9 downto 0);
      Q : out std_logic_vector(9 downto 0)
    );
  end component;

  component CDR is
    port (
      ref_clk, rst_n, d_in : in std_logic;
      rx_clk_out, d_out : out std_logic
    );
  end component;


begin

  data_gen : PRNG
    port map (
      clk   => tx_clk,
      rst_n => prng_rst_n,
      load  => load,
      seed  => seed,
      Q     => prng_out
    );

  d_in <= prng_out(9);

  dut : CDR
    port map (
      ref_clk     => ref_clk,
      rst_n       => rst_n,
      d_in        => d_in,
      rx_clk_out  => rx_clk,
      d_out       => d_out
    );


  tx_clk  <= not tx_clk after 7.9 ns;
  ref_clk <= not ref_clk after 1 ns;
  rst_n <= '0', '1' after 4 ns;
  prng_rst_n <= '0', '1' after 16 ns;
  load <= '1', '0' after 32 ns;

end test;
