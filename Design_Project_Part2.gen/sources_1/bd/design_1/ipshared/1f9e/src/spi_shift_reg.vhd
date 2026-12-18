----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2026 09:32:16 AM
-- Design Name: 
-- Module Name: spi_shift_reg - Behavioral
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

entity spi_shift_reg is
	Port (
		sys_clk : in std_logic;
		sys_rst_n : in std_logic;
		fall_en : in std_logic;
		rise_en : in std_logic;
		load : in std_logic;
		tx_data : in std_logic_vector(15 downto 0);
		miso : in std_logic;
		latch_rx : in std_logic;
		mosi : out std_logic := '0';
		rx_data : out std_logic_vector(15 downto 0) := (others => '0')
	);
end spi_shift_reg;

architecture Behavioral of spi_shift_reg is
	signal transmit_shift_register : std_logic_vector(15 downto 0) := (others => '0');
	signal receive_shift_register  : std_logic_vector(15 downto 0) := (others => '0');
begin

	SPI_SHIFT : process(sys_clk)
	begin
		if (rising_edge(sys_clk)) then
			if (not sys_rst_n) then
				transmit_shift_register <= (others => '0');
				receive_shift_register  <= (others => '0');
				mosi <= '0';
				rx_data <= (others => '0');
			else
				if (load) then
					transmit_shift_register <= tx_data;
				elsif (fall_en) then
					mosi <= transmit_shift_register(15);
					transmit_shift_register <= (transmit_shift_register(14 downto 0), '0');
				end if;
				
				if (latch_rx) then
					rx_data <= receive_shift_register;
				end if;
				if (rise_en) then
					receive_shift_register <= (receive_shift_register(14 downto 0), miso);
				end if;
			end if;
		end if;
  	end process;


end Behavioral;
