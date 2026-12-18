----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2026 09:32:16 AM
-- Design Name: 
-- Module Name: spi_cs_ctrl - Behavioral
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity spi_cs_ctrl is
	Port (
		sys_clk : in std_logic;
		sys_rst_n : in std_logic;
		assert_cs : in std_logic;
		deassert_cs : in std_logic;
		cs_n : out std_logic := '1'
	);
end spi_cs_ctrl;

architecture Behavioral of spi_cs_ctrl is

begin
	SPI_CS : process(sys_clk)
	begin
		if (rising_edge(sys_clk)) then
			if (not sys_rst_n or deassert_cs) then
				cs_n <= '1';
			elsif (assert_cs) then
				cs_n <= '0';
			else
				cs_n <= cs_n;
			end if;
		end if;
	end process;

end Behavioral;