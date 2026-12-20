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
  type prod_array   is array (0 to 15) of signed(31 downto 0);
  type sum1_array   is array (0 to 7)  of signed(32 downto 0);
  type sum2_array   is array (0 to 3)  of signed(33 downto 0);
  type sum3_array   is array (0 to 1)  of signed(34 downto 0);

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
  signal prod : prod_array   := (others => (others => '0'));
  signal s1   : sum1_array   := (others => (others => '0'));
  signal s2   : sum2_array   := (others => (others => '0'));
  signal s3   : sum3_array   := (others => (others => '0'));
  signal s4   : signed(35 downto 0) := (others => '0');
begin
  process (clk)
    variable shifted : signed(35 downto 0);
  begin
    if rising_edge(clk) then
      -- shift register
      taps(0) <= din;
      for i in 1 to 15 loop
        taps(i) <= taps(i-1);
      end loop;

      -- stage 1: multiply
      for k in 0 to 15 loop
        prod(k) <= COEFFS(k) * taps(k);
      end loop;

      -- stage 2: 16 -> 8
      for j in 0 to 7 loop
        s1(j) <= resize(prod(2*j), 33) + resize(prod(2*j+1), 33);
      end loop;

      -- stage 3: 8 -> 4
      for l in 0 to 3 loop
        s2(l) <= resize(s1(2*l), 34) + resize(s1(2*l+1), 34);
      end loop;

      -- stage 4: 4 -> 2
      for m in 0 to 1 loop
        s3(m) <= resize(s2(2*m), 35) + resize(s2(2*m+1), 35);
      end loop;

      -- stage 5: 2 -> 1
      s4 <= resize(s3(0), 36) + resize(s3(1), 36);

      -- stage 6: scale, saturate, register
      shifted := shift_right(s4, 15);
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