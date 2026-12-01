library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Package ini mengumpulkan function konversi BCD/hex -> pola segmen seven-segment
-- supaya bisa dipakai ulang (reuse) di berbagai entity, tanpa perlu menyalin-ulang
-- case statement yang sama di setiap top-level (lihat Jobsheet 5, 12, dan 13).

package bcd7seg_pkg is

    -- Konversi 4-bit BCD/hex (0-F) menjadi pola 7-segmen (gfedcba, common anode, aktif LOW)
    function bcd_to_seg(digit : STD_LOGIC_VECTOR(3 downto 0)) return STD_LOGIC_VECTOR;

end package bcd7seg_pkg;

package body bcd7seg_pkg is

    function bcd_to_seg(digit : STD_LOGIC_VECTOR(3 downto 0)) return STD_LOGIC_VECTOR is
    begin
        case digit is
            when "0000" => return "1000000"; -- 0
            when "0001" => return "1111001"; -- 1
            when "0010" => return "0100100"; -- 2
            when "0011" => return "0110000"; -- 3
            when "0100" => return "0011001"; -- 4
            when "0101" => return "0010010"; -- 5
            when "0110" => return "0000010"; -- 6
            when "0111" => return "1111000"; -- 7
            when "1000" => return "0000000"; -- 8
            when "1001" => return "0010000"; -- 9
            when "1010" => return "0001000"; -- A
            when "1011" => return "0000011"; -- b
            when "1100" => return "1000110"; -- C
            when "1101" => return "0100001"; -- d
            when "1110" => return "0000110"; -- E
            when "1111" => return "0001110"; -- F
            when others => return "0111111"; -- default: tanda '-' (segmen g saja menyala)
        end case;
    end function;

end package body bcd7seg_pkg;
