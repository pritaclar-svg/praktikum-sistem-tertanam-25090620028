library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Package ini mengumpulkan function konversi BCD/hex -> pola segmen seven-segment
-- supaya bisa dipakai ulang (reuse) di berbagai entity, tanpa perlu menyalin-ulang
-- case statement yang sama di setiap top-level (lihat Jobsheet 5, 12, dan 13).

package bcd7seg_pkg is

    -- Konversi 4-bit BCD/hex (0-F) menjadi pola 7-segmen (gfedcba, common anode, aktif LOW)
    function bcd_to_seg(digit : STD_LOGIC_VECTOR(3 downto 0)) return STD_LOGIC_VECTOR;

    -- Tugas Praktikum 1: kebalikan dari bcd_to_seg.
    -- Diberi pola 7-segmen (gfedcba, common anode, aktif LOW), kembalikan digit BCD/hex 4-bit.
    -- Asumsi: pola yang diberikan SELALU valid/dikenali (salah satu dari 16 pola 0-F).
    function seg_to_bcd(seg_pattern : STD_LOGIC_VECTOR(6 downto 0)) return STD_LOGIC_VECTOR;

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

    function seg_to_bcd(seg_pattern : STD_LOGIC_VECTOR(6 downto 0)) return STD_LOGIC_VECTOR is
    begin
        -- Pemetaan 1-ke-1 kebalikan dari bcd_to_seg: pola segmen -> digit BCD/hex.
        -- Karena asumsi soal menyatakan pola SELALU valid/dikenali, branch 'others'
        -- di bawah ini murni formalitas sintaks VHDL (wajib ada agar case lengkap)
        -- dan tidak akan pernah benar-benar tereksekusi sesuai asumsi tersebut.
        case seg_pattern is
            when "1000000" => return "0000"; -- 0
            when "1111001" => return "0001"; -- 1
            when "0100100" => return "0010"; -- 2
            when "0110000" => return "0011"; -- 3
            when "0011001" => return "0100"; -- 4
            when "0010010" => return "0101"; -- 5
            when "0000010" => return "0110"; -- 6
            when "1111000" => return "0111"; -- 7
            when "0000000" => return "1000"; -- 8
            when "0010000" => return "1001"; -- 9
            when "0001000" => return "1010"; -- A
            when "0000011" => return "1011"; -- b
            when "1000110" => return "1100"; -- C
            when "0100001" => return "1101"; -- d
            when "0000110" => return "1110"; -- E
            when "0001110" => return "1111"; -- F
            when others    => return "0000"; -- tidak akan tercapai (lihat asumsi di atas)
        end case;
    end function;

end package body bcd7seg_pkg;
