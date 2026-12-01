library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Refactor dari Jobsheet 5: decoder hex->7-segmen yang semula ditulis sebagai
-- case statement langsung di dalam process, sekarang dipanggil melalui
-- function bcd_to_seg() dari package bcd7seg_pkg (Kode 14.1).
-- Driver ini memultipleks 4 digit dari satu data 16-bit (4 nibble hex).

library work;
use work.bcd7seg_pkg.all;

entity seven_seg_driver is
    Port ( clk      : in  STD_LOGIC;                      -- 100 MHz onboard
           data_in  : in  STD_LOGIC_VECTOR(15 downto 0);   -- 4 digit hex: digit3 digit2 digit1 digit0
           seg      : out STD_LOGIC_VECTOR(6 downto 0);    -- segmen a..g
           an       : out STD_LOGIC_VECTOR(3 downto 0) );  -- anode 4 digit
end seven_seg_driver;

architecture Behavioral of seven_seg_driver is

    signal refresh_cnt    : STD_LOGIC_VECTOR(19 downto 0) := (others => '0');
    signal digit_sel      : STD_LOGIC_VECTOR(1 downto 0);
    signal current_nibble : STD_LOGIC_VECTOR(3 downto 0);

begin

    -- counter refresh untuk multiplexing 4 digit (lihat Jobsheet 5)
    process(clk)
    begin
        if rising_edge(clk) then
            refresh_cnt <= std_logic_vector(unsigned(refresh_cnt) + 1);
        end if;
    end process;

    digit_sel <= refresh_cnt(19 downto 18);

    process(digit_sel, data_in)
    begin
        case digit_sel is
            when "00" =>
                an <= "1110";                         -- digit paling kanan aktif
                current_nibble <= data_in(3 downto 0);  -- digit0
            when "01" =>
                an <= "1101";                         -- digit kedua dari kanan
                current_nibble <= data_in(7 downto 4);  -- digit1
            when "10" =>
                an <= "1011";                         -- digit kedua dari kiri
                current_nibble <= data_in(11 downto 8); -- digit2
            when others =>
                an <= "0111";                         -- digit paling kiri
                current_nibble <= data_in(15 downto 12);-- digit3
        end case;
    end process;

    -- Pemanggilan function dari package, menggantikan case statement manual
    seg <= bcd_to_seg(current_nibble);

end Behavioral;
