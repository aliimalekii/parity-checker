library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_parity_checker_4bit is
end entity;

architecture sim of tb_parity_checker_4bit is
    signal d   : std_logic_vector(3 downto 0) := "0000";
    signal err : std_logic;
begin
    uut: entity work.parity_checker_4bit
        port map (d => d, err => err);

    stim: process
    begin
        for i in 0 to 15 loop
            d <= std_logic_vector(to_unsigned(i, 4));
            wait for 10 ns;
        end loop;
        wait;
    end process;
end architecture;
