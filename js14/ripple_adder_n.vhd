library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_adder_n is
    Generic ( N : integer := 8 );
    Port ( a, b : in  STD_LOGIC_VECTOR(N-1 downto 0);
           cin  : in  STD_LOGIC;
           sum  : out STD_LOGIC_VECTOR(N-1 downto 0);
           cout : out STD_LOGIC );
end ripple_adder_n;

architecture Structural of ripple_adder_n is
    signal carry : STD_LOGIC_VECTOR(N downto 0);
begin

    carry(0) <= cin;
    cout     <= carry(N);

    -- Replikasi N buah full-adder 1-bit secara otomatis (parametrik lewat generic N)
    GEN_FA: for i in 0 to N-1 generate
        sum(i)     <= a(i) xor b(i) xor carry(i);
        carry(i+1) <= (a(i) and b(i)) or (a(i) and carry(i)) or (b(i) and carry(i));
    end generate GEN_FA;

end Structural;
