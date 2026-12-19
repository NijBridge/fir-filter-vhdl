library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg16 is
  port (
    clk  : in  std_logic;
    din  : in  signed(15 downto 0);
    dout : out signed(15 downto 0)
  );
end entity;

architecture rtl of reg16 is
begin
  process (clk)
  begin
    if rising_edge(clk) then
      dout <= din;
    end if;
  end process;
end architecture;