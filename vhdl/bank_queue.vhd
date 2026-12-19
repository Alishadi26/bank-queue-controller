library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bank_queue is
  port ( next_btn, reset_btn   : in  std_logic;
         seg_u, seg_t, seg_h   : out std_logic_vector(6 downto 0) );
end bank_queue;

architecture structural of bank_queue is
  signal qu, qt, qh    : std_logic_vector(3 downto 0);
  signal c_u, c_t, c_h : std_logic;
begin
  units    : entity work.bcd_counter port map (next_btn, reset_btn, qu, c_u);
  tens     : entity work.bcd_counter port map (c_u,      reset_btn, qt, c_t);
  hundreds : entity work.bcd_counter port map (c_t,      reset_btn, qh, c_h);
  dec_u : entity work.bcd_7seg port map (qu, seg_u);
  dec_t : entity work.bcd_7seg port map (qt, seg_t);
  dec_h : entity work.bcd_7seg port map (qh, seg_h);
end structural;
