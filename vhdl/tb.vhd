library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb is
end tb;

architecture sim of tb is
  signal next_btn, reset_btn : std_logic := '0';
  signal seg_u, seg_t, seg_h : std_logic_vector(6 downto 0);
begin
  uut : entity work.bank_queue
    port map (next_btn, reset_btn, seg_u, seg_t, seg_h);

  process
  begin
    reset_btn <= '1'; wait for 10 ns;
    reset_btn <= '0'; wait for 10 ns;
    for i in 1 to 12 loop
      next_btn <= '1'; wait for 10 ns;
      next_btn <= '0'; wait for 10 ns;
    end loop;
    reset_btn <= '1'; wait for 10 ns;
    reset_btn <= '0'; wait for 10 ns;
    wait;
  end process;
end sim;
