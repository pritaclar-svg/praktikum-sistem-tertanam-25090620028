library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Testbench untuk Prosedur 1: Memverifikasi bahwa seven_seg_driver
-- tetap berfungsi dengan benar setelah refactored menggunakan package bcd7seg_pkg.

entity tb_seven_seg_driver is
end tb_seven_seg_driver;

architecture sim of tb_seven_seg_driver is
    signal clk     : STD_LOGIC := '0';
    signal data_in : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal seg     : STD_LOGIC_VECTOR(6 downto 0);
    signal an      : STD_LOGIC_VECTOR(3 downto 0);

    constant clk_period : time := 10 ns; -- 100 MHz
begin

    uut: entity work.seven_seg_driver
        port map (
            clk     => clk,
            data_in => data_in,
            seg     => seg,
            an      => an
        );

    -- Pembangkit clock 100 MHz
    clk_process: process
    begin
        clk <= '0';
        wait for clk_period / 2;
        clk <= '1';
        wait for clk_period / 2;
    end process;

    -- Stimulus pengujian
    stim_proc: process
    begin
        -- Uji tampilan angka "1234" pada 4 digit seven-segment
        -- digit3 = 1, digit2 = 2, digit1 = 3, digit0 = 4
        data_in <= x"1234";
        wait for 3 ms; -- Cukup untuk melihat perpindahan digit multiplexing

        -- Uji tampilan huruf heksadesimal "AbCd"
        data_in <= x"ABCD";
        wait for 3 ms;

        report "Simulasi tb_seven_seg_driver selesai." severity note;
        wait;
    end process;

end sim;
