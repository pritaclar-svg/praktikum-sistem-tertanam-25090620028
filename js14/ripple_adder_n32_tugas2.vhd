library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Tugas Praktikum 2: N-bit Ripple Carry Adder (Konfigurasi N = 32)
entity ripple_adder_n32_tugas2 is
    Generic (
        N : integer := 32
    );
    Port (
        a    : in  STD_LOGIC_VECTOR(N-1 downto 0);
        b    : in  STD_LOGIC_VECTOR(N-1 downto 0);
        cin  : in  STD_LOGIC;
        sum  : out STD_LOGIC_VECTOR(N-1 downto 0);
        cout : out STD_LOGIC
    );
end ripple_adder_n32_tugas2;

architecture Behavioral of ripple_adder_n32_tugas2 is
    signal c : STD_LOGIC_VECTOR(N downto 0);
begin
    c(0) <= cin;

    GEN_FA: for i in 0 to N-1 generate
        sum(i) <= a(i) xor b(i) xor c(i);
        c(i+1) <= (a(i) and b(i)) or (c(i) and (a(i) xor b(i)));
    end generate GEN_FA;

    cout <= c(N);
end Behavioral;