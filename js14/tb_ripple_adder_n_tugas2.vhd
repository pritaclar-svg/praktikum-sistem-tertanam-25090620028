library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Testbench Tugas Praktikum 2: Verifikasi ripple_adder_n8_tugas2 & ripple_adder_n32_tugas2
entity tb_ripple_adder_n_tugas2 is
end tb_ripple_adder_n_tugas2;

architecture sim of tb_ripple_adder_n_tugas2 is
    component ripple_adder_n8_tugas2 is
        Generic ( N : integer := 8 );
        Port (
            a    : in  STD_LOGIC_VECTOR(N-1 downto 0);
            b    : in  STD_LOGIC_VECTOR(N-1 downto 0);
            cin  : in  STD_LOGIC;
            sum  : out STD_LOGIC_VECTOR(N-1 downto 0);
            cout : out STD_LOGIC
        );
    end component;

    component ripple_adder_n32_tugas2 is
        Generic ( N : integer := 32 );
        Port (
            a    : in  STD_LOGIC_VECTOR(N-1 downto 0);
            b    : in  STD_LOGIC_VECTOR(N-1 downto 0);
            cin  : in  STD_LOGIC;
            sum  : out STD_LOGIC_VECTOR(N-1 downto 0);
            cout : out STD_LOGIC
        );
    end component;

    -- Sinyal untuk N = 8
    signal a8, b8, sum8    : STD_LOGIC_VECTOR(7 downto 0);
    signal cin8, cout8     : STD_LOGIC;

    -- Sinyal untuk N = 32
    signal a32, b32, sum32 : STD_LOGIC_VECTOR(31 downto 0);
    signal cin32, cout32   : STD_LOGIC;

begin

    DUT8: ripple_adder_n8_tugas2
        generic map (N => 8)
        port map (a => a8, b => b8, cin => cin8, sum => sum8, cout => cout8);

    DUT32: ripple_adder_n32_tugas2
        generic map (N => 32)
        port map (a => a32, b => b32, cin => cin32, sum => sum32, cout => cout32);

    stim_proc: process
    begin
        -- Inisialisasi awal
        a8 <= (others => '0'); b8 <= (others => '0'); cin8 <= '0';
        a32 <= (others => '0'); b32 <= (others => '0'); cin32 <= '0';
        wait for 20 ns;

        -- Uji N = 8 normal: 100 + 20 + 0 = 120
        a8 <= std_logic_vector(to_unsigned(100, 8));
        b8 <= std_logic_vector(to_unsigned(20, 8));
        cin8 <= '0';
        wait for 20 ns;
        assert (unsigned(sum8) = 120 and cout8 = '0')
            report "GAGAL N=8 normal" severity error;
        report "Tugas 2 - N=8 OK: sum=" & integer'image(to_integer(unsigned(sum8))) &
               " cout=" & std_logic'image(cout8);

        -- Uji N = 8 overflow: 255 + 1 = 0, cout = 1
        a8 <= x"FF"; b8 <= x"01"; cin8 <= '0';
        wait for 20 ns;
        assert (sum8 = x"00" and cout8 = '1')
            report "GAGAL N=8 overflow" severity error;
        report "Tugas 2 - N=8 OK: overflow terdeteksi, sum=0x00, cout=1";

        -- Uji N = 32 normal: 0x00010000 + 0x00020000 = 0x00030000
        a32 <= x"00010000"; b32 <= x"00020000"; cin32 <= '0';
        wait for 20 ns;
        assert (sum32 = x"00030000" and cout32 = '0')
            report "GAGAL N=32 normal" severity error;
        report "Tugas 2 - N=32 OK: sum=0x00030000 cout='0'";

        -- Uji N = 32 overflow: 0xFFFFFFFF + 1 = 0x00000000, cout = 1
        a32 <= x"FFFFFFFF"; b32 <= x"00000001"; cin32 <= '0';
        wait for 20 ns;
        assert (sum32 = x"00000000" and cout32 = '1')
            report "GAGAL N=32 overflow" severity error;
        report "Tugas 2 - N=32 OK: overflow terdeteksi, sum=0x00000000, cout=1";

        report "Semua pengujian Tugas 2 (N=8 dan N=32) SELESAI.";
        wait;
    end process;

end sim;