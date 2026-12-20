library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;

entity tb_fir is
  generic (
    IN_FILE  : string  := "tb/vectors/input.txt";
    EXP_FILE : string  := "tb/vectors/expected.txt";
    LAT      : integer := 6    -- pipeline latency: 1 for v1 (simple), 6 for v2 (pipelined)
  );
end entity;

architecture sim of tb_fir is
  constant MAX_SAMPLES : integer := 20000;
  type int_array is array (0 to MAX_SAMPLES - 1) of integer;

  signal clk  : std_logic := '0';
  signal din  : signed(15 downto 0) := (others => '0');
  signal dout : signed(15 downto 0);
begin
  -- 100 MHz clock
  clk <= not clk after 5 ns;

  dut : entity work.fir
    port map (clk => clk, din => din, dout => dout);

  stim : process
    file f_in, f_exp : text;
    variable l      : line;
    variable v      : integer;
    variable x, y   : int_array;
    variable n_in   : integer := 0;
    variable n_exp  : integer := 0;
    variable errors : integer := 0;

    -- compare the current dout with expected output number idx
    procedure check (idx : integer) is
    begin
      if dout /= to_signed(y(idx), 16) then
        errors := errors + 1;
        if errors <= 10 then
          report "Mismatch at output " & integer'image(idx) &
                 ": got " & integer'image(to_integer(dout)) &
                 ", expected " & integer'image(y(idx))
            severity error;
        end if;
      end if;
    end procedure;
  begin
    -- 1. read both vector files into arrays
    file_open(f_in, IN_FILE, read_mode);
    while not endfile(f_in) loop
      readline(f_in, l);
      if l'length > 0 then
        read(l, v);
        x(n_in) := v;
        n_in := n_in + 1;
      end if;
    end loop;
    file_close(f_in);

    file_open(f_exp, EXP_FILE, read_mode);
    while not endfile(f_exp) loop
      readline(f_exp, l);
      if l'length > 0 then
        read(l, v);
        y(n_exp) := v;
        n_exp := n_exp + 1;
      end if;
    end loop;
    file_close(f_exp);

    assert n_in > 0 and n_in = n_exp
      report "Vector files empty or different lengths"
      severity failure;

    -- 2. drive one sample per clock and check the output
    for n in 0 to n_in - 1 loop
      din <= to_signed(x(n), 16);
      wait until rising_edge(clk);   -- this edge captures x(n)
      wait for 1 ns;                 -- let dout settle
      if n >= LAT then
        check(n - LAT);              -- dout now holds the result for x(n-LAT)
      end if;
    end loop;

    -- 3. keep clocking for LAT more cycles to flush out the last results
    for n in n_in to n_in + LAT - 1 loop
      din <= (others => '0');
      wait until rising_edge(clk);
      wait for 1 ns;
      check(n - LAT);
    end loop;

    -- 4. verdict
    if errors = 0 then
      report "PASS: all " & integer'image(n_in) &
             " outputs match (LAT = " & integer'image(LAT) & ")";
      finish;
    else
      report "FAIL: " & integer'image(errors) &
             " mismatches (LAT = " & integer'image(LAT) & ")"
        severity failure;
    end if;
    wait;
  end process;
end architecture;