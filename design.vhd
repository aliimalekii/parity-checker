library ieee;
use ieee.std_logic_1164.all;

entity parity_checker_4bit is
    port (
        d   : in  std_logic_vector(3 downto 0);
        err : out std_logic
    );
end entity;

architecture rtl of parity_checker_4bit is
begin
    err <= d(3) xor d(2) xor d(1) xor d(0);
end architecture;
