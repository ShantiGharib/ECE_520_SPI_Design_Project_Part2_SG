----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2026 09:32:16 AM
-- Design Name: 
-- Module Name: spi_clk_div - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity spi_clk_div is
	Port ( 
		sys_clk : in std_logic;
		sys_rst_n : in std_logic;
		clk_div : in std_logic_vector(7 downto 0);
		en : in std_logic;
		fall_en : out std_logic := '0';
		rise_en : out std_logic := '0'
	);
end spi_clk_div;

architecture Behavioral of spi_clk_div is
	signal spi_counter : unsigned(7 downto 0) := (others => '0');
	signal phase_bit : std_logic := '0';
	signal internal_fall_en, internal_rise_en : std_logic := '0';
begin
	rise_en <= internal_rise_en and en;
	fall_en <= internal_fall_en and en;

	SPI : process(sys_clk)
  	begin
		if (rising_edge(sys_clk)) then
			internal_fall_en <= '0';
			internal_rise_en <= '0';
			if (not sys_rst_n or not en) then
				spi_counter <= (others => '0');
				phase_bit <= '0';
				internal_fall_en <= '0';
				internal_rise_en <= '0';
			elsif (not (spi_counter < unsigned(clk_div))) then
				spi_counter <= (others => '0');
				if (phase_bit = '0') then
					internal_fall_en <= '1';
				else
					internal_rise_en <= '1';
				end if;
				phase_bit <= not phase_bit;
			else
				spi_counter <= spi_counter + 1;
			end if;
		end if;
	end process;


end Behavioral;
