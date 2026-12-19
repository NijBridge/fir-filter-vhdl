library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_reg16 is
end entity;

architecture sim of tb_reg16 is
  signal clk  : std_logic := '0';
  signal din  : signed(15 downto 0) := (others => '0');
  signal dout : signed(15 downto 0);
begin
  clk <= not clk after 5 ns;              -- 10 ns period, so 100 MHz

  dut : entity work.reg16
    port map (clk => clk, din => din, dout => dout);

  stim : process
  begin
    din <= to_signed(1234, 16);
    wait for 20 ns;
    assert dout = to_signed(1234, 16)
      report "FAIL: dout did not follow din" severity error;
    report "test finished";
    wait;
  end process;
end architecture;