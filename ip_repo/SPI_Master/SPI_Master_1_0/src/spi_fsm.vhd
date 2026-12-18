----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2026 09:32:16 AM
-- Design Name: 
-- Module Name: spi_fsm - Behavioral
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

entity spi_fsm is
	Port (
		sys_clk : in std_logic;
		sys_rst_n : in std_logic;
		spi_en : in std_logic;
		start : in std_logic;
		fall_en : in std_logic;
		rise_en : in std_logic;
		sclk : out std_logic := '1';
		clk_div_en, load, latch_rx, assert_cs, deassert_cs, busy, done : out std_logic := '0'
	);
end spi_fsm;

architecture Behavioral of spi_fsm is
	type SPI_FSM_STATES is (IDLE_ST, TRANSFER_ST, DONE_ST);
	signal curr_state : SPI_FSM_STATES := IDLE_ST;
	signal counter : unsigned(3 downto 0) := (others => '0');
begin
	FSM : process(sys_clk)
	begin
		if (rising_edge(sys_clk)) then
			if (not sys_rst_n) then
				curr_state <= IDLE_ST;
				sclk <= '1';
				clk_div_en <= '0';
				load <= '0';
				latch_rx <= '0';
				assert_cs <= '0';
				deassert_cs <= '0';
				busy <= '0';
				done <= '0';
				counter <= (others => '0');
			else
				case curr_state is
				when IDLE_ST =>
					sclk <= '1';
					clk_div_en <= '0';
					deassert_cs <= '0';
					busy <= '0';
					done <= '0';
					if (start = '1' and spi_en = '1') then
						curr_state <= TRANSFER_ST;
						busy <= '1';
						load <= '1';
						assert_cs <= '1';
						clk_div_en <= '1';
					end if;
				when TRANSFER_ST =>
					load <= '0';
					assert_cs <= '0';
					if (rise_en) then
						sclk <= '1';
						if (not (counter < 4d"15")) then
							curr_state <= DONE_ST;
							latch_rx <= '1';
							deassert_cs <= '1';
							busy <= '0';
							done <= '1';
							clk_div_en <= '0';
						else
							counter <= counter + 1;
						end if;
					elsif (fall_en) then
						sclk <= '0';
					end if;
				when DONE_ST =>
					curr_state <= IDLE_ST;
					busy <= '0';
					done <= '0';
					deassert_cs <= '0';
					latch_rx <= '0';
					clk_div_en <= '0';
					counter <= (others => '0');
					sclk <= '1';
				end case;
			end if;
		end if;
	end process;

end Behavioral;
