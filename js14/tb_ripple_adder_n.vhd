library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Testbench ini menginstansiasi ripple_adder_n tiga kali dengan generic N
-- berbeda (4, 8, dan 16) untuk membuktikan sifat reusable/parametrik dari
-- generate statement. Setiap instance diuji dengan beberapa kombinasi input
-- dan hasilnya diverifikasi memakai assert.

entity tb_ripple_adder_n is
end tb_ripple_adder_n;

architecture sim of tb_ripple_adder_n is

    -- ===== Instance N = 4 =====
    signal a4, b4, sum4 : STD_LOGIC_VECTOR(3 downto 0);
    signal cin4, cout4  : STD_LOGIC;

    -- ===== Instance N = 8 =====
    signal a8, b8, sum8 : STD_LOGIC_VECTOR(7 downto 0);
    signal cin8, cout8  : STD_LOGIC;

    -- ===== Instance N = 16 =====
    signal a16, b16, sum16 : STD_LOGIC_VECTOR(15 downto 0);
    signal cin16, cout16   : STD_LOGIC;

begin

    uut4: entity work.ripple_adder_n
        generic map ( N => 4 )
        port map ( a => a4, b => b4, cin => cin4, sum => sum4, cout => cout4 );

    uut8: entity work.ripple_adder_n
        generic map ( N => 8 )
        port map ( a => a8, b => b8, cin => cin8, sum => sum8, cout => cout8 );

    uut16: entity work.ripple_adder_n
        generic map ( N => 16 )
        port map ( a => a16, b => b16, cin => cin16, sum => sum16, cout => cout16 );

    stim_proc: process
        -- variabel bantu untuk menghitung hasil yang diharapkan (expected)
        variable expected : unsigned(16 downto 0); -- cukup lebar untuk N=16 + carry
    begin
        ------------------------------------------------------------------
        -- Uji N = 4
        ------------------------------------------------------------------
        a4 <= "0011"; b4 <= "0101"; cin4 <= '0';  -- 3 + 5 = 8
        wait for 20 ns;
        expected := resize(unsigned(a4), 17) + resize(unsigned(b4), 17) + 0;
        assert (unsigned(sum4) = expected(3 downto 0)) and (cout4 = expected(4))
            report "GAGAL: N=4, 3+5+0 tidak sesuai" severity error;
        report "N=4 OK: sum=" & integer'image(to_integer(unsigned(sum4))) &
               " cout=" & std_logic'image(cout4);

        a4 <= "1111"; b4 <= "0001"; cin4 <= '0';  -- 15 + 1 = 16 -> overflow, cout=1
        wait for 20 ns;
        assert (unsigned(sum4) = "0000") and (cout4 = '1')
            report "GAGAL: N=4, 15+1 tidak overflow dengan benar" severity error;
        report "N=4 OK: overflow terdeteksi, sum=0000, cout=1";

        ------------------------------------------------------------------
        -- Uji N = 8
        ------------------------------------------------------------------
        a8 <= x"4D"; b8 <= x"2B"; cin8 <= '0';  -- 77 + 43 = 120
        wait for 20 ns;
        assert (unsigned(sum8) = 120) and (cout8 = '0')
            report "GAGAL: N=8, 0x4D+0x2B tidak sesuai" severity error;
        report "N=8 OK: sum=" & integer'image(to_integer(unsigned(sum8))) &
               " cout=" & std_logic'image(cout8);

        a8 <= x"FF"; b8 <= x"01"; cin8 <= '0';  -- 255 + 1 = 256 -> overflow
        wait for 20 ns;
        assert (unsigned(sum8) = 0) and (cout8 = '1')
            report "GAGAL: N=8, 0xFF+0x01 tidak overflow dengan benar" severity error;
        report "N=8 OK: overflow terdeteksi, sum=0x00, cout=1";

        ------------------------------------------------------------------
        -- Uji N = 16
        ------------------------------------------------------------------
        a16 <= x"1234"; b16 <= x"5678"; cin16 <= '0';  -- 0x1234 + 0x5678 = 0x68AC
        wait for 20 ns;
        assert (unsigned(sum16) = x"68AC") and (cout16 = '0')
            report "GAGAL: N=16, 0x1234+0x5678 tidak sesuai" severity error;
        report "N=16 OK: sum=0x" &
               integer'image(to_integer(unsigned(sum16))) & " cout=" & std_logic'image(cout16);

        a16 <= x"FFFF"; b16 <= x"0001"; cin16 <= '0';  -- overflow
        wait for 20 ns;
        assert (unsigned(sum16) = x"0000") and (cout16 = '1')
            report "GAGAL: N=16, 0xFFFF+0x0001 tidak overflow dengan benar" severity error;
        report "N=16 OK: overflow terdeteksi, sum=0x0000, cout=1";

        report "Semua pengujian ripple_adder_n (N=4,8,16) SELESAI.";
        wait;
    end process;

end sim;
