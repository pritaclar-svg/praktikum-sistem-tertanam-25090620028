library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

library work;
use work.bcd7seg_pkg.all;

-- Testbench untuk memverifikasi function seg_to_bcd (Tugas Praktikum 1).
-- Strategi pengujian: round-trip. Untuk setiap digit 0-F, panggil bcd_to_seg()
-- untuk mendapatkan pola segmen, lalu panggil seg_to_bcd() pada pola tersebut.
-- Hasilnya HARUS sama dengan digit semula jika kedua function konsisten
-- (saling invers satu sama lain).

entity tb_bcd7seg_pkg is
end tb_bcd7seg_pkg;

architecture sim of tb_bcd7seg_pkg is
begin

    stim_proc: process
        variable digit_in   : STD_LOGIC_VECTOR(3 downto 0);
        variable seg_pat    : STD_LOGIC_VECTOR(6 downto 0);
        variable digit_out  : STD_LOGIC_VECTOR(3 downto 0);
    begin
        for i in 0 to 15 loop
            digit_in := std_logic_vector(to_unsigned(i, 4));

            seg_pat   := bcd_to_seg(digit_in);
            digit_out := seg_to_bcd(seg_pat);

            assert digit_out = digit_in
                report "GAGAL round-trip pada digit " & integer'image(i) &
                       ": bcd_to_seg->seg_to_bcd menghasilkan " &
                       integer'image(to_integer(unsigned(digit_out))) &
                       ", seharusnya " & integer'image(i)
                severity error;

            report "Digit " & integer'image(i) & " OK: seg_pattern=" &
                   integer'image(to_integer(unsigned(seg_pat))) &
                   " -> kembali ke digit " & integer'image(to_integer(unsigned(digit_out)));

            wait for 10 ns;
        end loop;

        report "Semua 16 digit (0-F) BERHASIL diverifikasi round-trip bcd_to_seg <-> seg_to_bcd.";
        wait;
    end process;

end sim;
