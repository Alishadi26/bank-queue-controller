library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bcd_counter is
  port ( clk, clr : in  std_logic;
         q        : out std_logic_vector(3 downto 0);
         carry    : out std_logic );
end bcd_counter;

architecture behav of bcd_counter is
  signal cnt : unsigned(3 downto 0) := (others => '0');
begin
  process(clk, clr)
  begin
    if clr = '1' then
      cnt <= (others => '0');
    elsif rising_edge(clk) then
      if cnt = 9 then
        cnt <= (others => '0');
      else
        cnt <= cnt + 1;
      end if;
    end if;
  end process;
  q     <= std_logic_vector(cnt);
  carry <= not cnt(3);
end behav;
