----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2026 09:32:16 AM
-- Design Name: 
-- Module Name: spi_master - Behavioral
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

entity spi_master is
	Port ( 
		sys_clk   : in  std_logic;
		sys_rst_n : in  std_logic;
		spi_en    : in  std_logic;
		start     : in  std_logic;
		clk_div   : in  std_logic_vector(7 downto 0);
		tx_data   : in  std_logic_vector(15 downto 0);
		miso 	  : in  std_logic;
		cs_n 	  : out std_logic;
		sclk 	  : out std_logic;
		mosi      : out std_logic;
		rx_data   : out std_logic_vector(15 downto 0);
		busy      : out std_logic;
		done      : out std_logic
	);
end spi_master;

architecture Behavioral of spi_master is
	signal fall_en : std_logic;
	signal rise_en : std_logic;
	signal load : std_logic;
	signal latch_rx : std_logic;
	signal assert_cs : std_logic;
	signal deassert_cs : std_logic;
	signal clk_div_en : std_logic;
begin
	spi_clk_div_inst: entity work.spi_clk_div
	port map (
	  sys_clk   => sys_clk,
	  sys_rst_n => sys_rst_n,
	  clk_div   => clk_div,
	  en        => clk_div_en,
	  fall_en   => fall_en,
	  rise_en   => rise_en
	);
	spi_shift_reg_inst: entity work.spi_shift_reg
	port map (
	  sys_clk   => sys_clk,
	  sys_rst_n => sys_rst_n,
	  fall_en   => fall_en,
	  rise_en   => rise_en,
	  load      => load,
	  tx_data   => tx_data,
	  miso      => miso,
	  latch_rx  => latch_rx,
	  mosi      => mosi,
	  rx_data   => rx_data
	);
	spi_cs_ctrl_inst: entity work.spi_cs_ctrl
	port map (
	  sys_clk     => sys_clk,
	  sys_rst_n   => sys_rst_n,
	  assert_cs   => assert_cs,
	  deassert_cs => deassert_cs,
	  cs_n        => cs_n
	);
	spi_fsm_inst: entity work.spi_fsm
	port map (
	  sys_clk     => sys_clk,
	  sys_rst_n   => sys_rst_n,
	  spi_en      => spi_en,
	  start       => start,
	  fall_en     => fall_en,
	  rise_en     => rise_en,
	  sclk        => sclk,
	  clk_div_en  => clk_div_en,
	  load        => load,
	  latch_rx    => latch_rx,
	  assert_cs   => assert_cs,
	  deassert_cs => deassert_cs,
	  busy        => busy,
	  done        => done
	);

end Behavioral;
