library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fir is
  port (
    clk  : in  std_logic;
    din  : in  signed(15 downto 0);
    dout : out signed(15 downto 0) := (others => '0')
  );
end entity;

architecture rtl of fir is
  type coeff_array  is array (0 to 15) of signed(15 downto 0);
  type sample_array is array (0 to 15) of signed(15 downto 0);

  constant COEFFS : coeff_array := (
    0  => to_signed(-42, 16),
    1  => to_signed(-177, 16),
    2  => to_signed(-406, 16),
    3  => to_signed(-352, 16),
    4  => to_signed(669, 16),
    5  => to_signed(2961, 16),
    6  => to_signed(5846, 16),
    7  => to_signed(7885, 16),
    8  => to_signed(7885, 16),
    9  => to_signed(5846, 16),
    10 => to_signed(2961, 16),
    11 => to_signed(669, 16),
    12 => to_signed(-352, 16),
    13 => to_signed(-406, 16),
    14 => to_signed(-177, 16),
    15 => to_signed(-42, 16)
  );

  signal taps : sample_array := (others => (others => '0'));
begin
  process (clk)
    variable acc     : signed(35 downto 0);
    variable shifted : signed(35 downto 0);
  begin
    if rising_edge(clk) then
      -- 1. shift register
      taps(0) <= din;
      for i in 1 to 15 loop
        taps(i) <= taps(i-1);
      end loop;

      -- 2. sum of products (36-bit accumulator)
      acc := (others => '0');
      for k in 0 to 15 loop
        acc := acc + resize(COEFFS(k) * taps(k), 36);
      end loop;

      -- 3. scale, saturate, register
      shifted := shift_right(acc, 15);
      if shifted > to_signed(32767, 36) then
        dout <= to_signed(32767, 16);
      elsif shifted < to_signed(-32768, 36) then
        dout <= to_signed(-32768, 16);
      else
        dout <= resize(shifted, 16);
      end if;
    end if;
  end process;
end architecture;