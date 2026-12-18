----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2026 09:32:16 AM
-- Design Name: 
-- Module Name: tb - Behavioral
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
use std.env.finish;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb is
--	Port ();
end tb;

architecture Behavioral of tb is
    constant CLK_PERIOD : time := 8 ns;

	signal miso 	 : std_logic := '0';
	signal cs_n 	 : std_logic;
	signal sclk 	 : std_logic;
	signal mosi      : std_logic;

    signal clk : std_logic := '0';
    constant C_S_AXI_DATA_WIDTH : integer := 32;
    constant C_S_AXI_ADDR_WIDTH : integer := 5;

    signal s_axi_araddr_in  :  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0); --RAC address
    signal s_axi_araddr_out :  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0'); --RAC address
    signal s_axi_arvalid : std_logic := '0'; --RAC valid
    signal s_axi_rvalid  :  std_logic; --RDC valid
    signal s_axi_rdata_in  : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal s_axi_rdata_out : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal s_axi_rready  : std_logic := '0'; --RDC ready
    signal s_axi_arready :  std_logic; --RAC ready
    signal s_axi_rresp : std_logic_vector(1 downto 0); --RDC response code(0x0-0x3) : 00(successful), 10(IP error), 11(Bad Address), 01(code unused)
    signal start_read, start_write :  std_logic := '0'; --brings FSM out of idle state
    signal temp_reset_read, temp_reset_write :  std_logic := '0';
    signal temp_axi_reset : std_logic := '0';
    signal global_reset : std_logic := '0';
    signal reset_read, reset_write, AXI_RESET_N :  std_logic;
    signal read_valid : std_logic;

    signal busy_read, busy_write  : std_logic; --ignores inputs when this signal is asserted
    signal s_axi_awaddr_in : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0); --WAC address
    signal s_axi_wdata_in  : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0); --WDC data
    signal s_axi_wstrb_in  : std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0); --WDC byte strobes
    signal s_axi_awaddr_out : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0)  := (others => '0'); --WAC address
    signal s_axi_wdata_out : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0)  := (others => '0'); --WDC data
    signal s_axi_wstrb_out : std_logic_vector( (C_S_AXI_DATA_WIDTH/8)-1 downto 0) := (others => '0');  --WDC byte strobes (ex. "1100" allows writing to bits 16:31)
    signal s_axi_awvalid : std_logic := '0'; --WAC valid
    signal s_axi_wvalid  : std_logic := '0'; --WDC valid
    signal s_axi_bvalid  :  std_logic; --WRC valid               
    signal s_axi_awready :  std_logic; --WAC ready
    signal s_axi_wready  :  std_logic; --WDC ready
    signal s_axi_bready  : std_logic := '0'; --WRC ready
    signal s_axi_bresp   :  std_logic_vector(1 downto 0); --WRC response code(0x0-0x3) : 00(successful), 10(IP error), 11(Bad Address), 01(code unused)

begin
    
    AXI_RESET_N <= not (global_reset or temp_axi_reset);
    reset_read <= (global_reset or temp_reset_read);
    reset_write <= (global_reset or temp_reset_write);

    axi_read_fsm_inst: entity work.AXI_Read_FSM
    generic map (
      AXI_DATA_BIT_WIDTH => C_S_AXI_DATA_WIDTH,
      AXI_ADDR_BIT_WIDTH => C_S_AXI_ADDR_WIDTH
    )
    port map (
      clk              => clk,
      start            => start_read,
      reset            => reset_read,
      busy             =>  busy_read,
      s_axi_araddr_in  => s_axi_araddr_in,
      s_axi_araddr_out => s_axi_araddr_out,
      s_axi_rdata_in   => s_axi_rdata_in,
      s_axi_rdata_out  => s_axi_rdata_out,
      s_axi_arvalid    => s_axi_arvalid,
      s_axi_rvalid     => s_axi_rvalid,
      s_axi_rready     => s_axi_rready,
      s_axi_arready    => s_axi_arready,
      s_axi_rresp      => s_axi_rresp,
      read_valid => read_valid
    );

    axi_write_fsm_inst: entity work.AXI_Write_FSM
    generic map (
      AXI_DATA_BIT_WIDTH => C_S_AXI_DATA_WIDTH,
      AXI_ADDR_BIT_WIDTH => C_S_AXI_ADDR_WIDTH
    )
    port map (
      clk              => clk,
      start            => start_write,
      reset            => reset_write,
      busy             =>  busy_write,
      s_axi_awaddr_in  => s_axi_awaddr_in,
      s_axi_wdata_in   => s_axi_wdata_in,
      s_axi_wstrb_in   => s_axi_wstrb_in,
      s_axi_awaddr_out => s_axi_awaddr_out,
      s_axi_wdata_out  => s_axi_wdata_out,
      s_axi_wstrb_out  => s_axi_wstrb_out,
      s_axi_awvalid    => s_axi_awvalid,
      s_axi_wvalid     => s_axi_wvalid,
      s_axi_bvalid     => s_axi_bvalid,
      s_axi_awready    => s_axi_awready,
      s_axi_wready     => s_axi_wready,
      s_axi_bready     => s_axi_bready,
      s_axi_bresp      => s_axi_bresp
    );

    spi_master_v1_0_s00_axi_inst: entity work.SPI_Master_v1_0_S00_AXI
    generic map (
      C_S_AXI_DATA_WIDTH => C_S_AXI_DATA_WIDTH,
      C_S_AXI_ADDR_WIDTH => C_S_AXI_ADDR_WIDTH
    )
    port map (
      miso          => miso,
      cs_n          => cs_n,
      sclk          => sclk,
      mosi          => mosi,
      S_AXI_ACLK    => clk,
      S_AXI_ARESETN => AXI_RESET_N,
      S_AXI_AWADDR  => s_axi_awaddr_out,
      S_AXI_AWPROT  => (others => '0'),
      S_AXI_AWVALID => S_AXI_AWVALID,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WDATA   => s_axi_wdata_out,
      S_AXI_WSTRB   => s_axi_wstrb_out,
      S_AXI_WVALID  => S_AXI_WVALID,
      S_AXI_WREADY  => S_AXI_WREADY,
      S_AXI_BRESP   => S_AXI_BRESP,
      S_AXI_BVALID  => S_AXI_BVALID,
      S_AXI_BREADY  => S_AXI_BREADY,
      S_AXI_ARADDR  => s_axi_araddr_out,
      S_AXI_ARPROT  => (others => '0'),
      S_AXI_ARVALID => S_AXI_ARVALID,
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_RDATA   => s_axi_rdata_in,
      S_AXI_RRESP   => S_AXI_RRESP,
      S_AXI_RVALID  => S_AXI_RVALID,
      S_AXI_RREADY  => S_AXI_RREADY
    );

	CLK_PROCESS : process
	begin
		clk <= '0';
		wait for CLK_PERIOD / 2;
		clk <= '1';
		wait for CLK_PERIOD / 2;
	end process;

	test_process : process
	constant MISO_FRAME : std_logic_vector(15 downto 0) := 16x"1940";
    constant FPGA_REV_REG    : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (3d"0", others => '0');
    constant SPI_RST_REG     : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (3d"1", others => '0');
    constant SPI_CTRL_REG    : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (3d"2", others => '0');
    constant SPI_STATUS_REG  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (3d"3", others => '0');
    constant SPI_TX_REG      : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (3d"4", others => '0');
    constant SPI_RX_REG      : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (3d"5", others => '0');
    constant SPI_CLK_DIV_REG : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (3d"6", others => '0');
	begin
		--step 1
		global_reset <= '1';
		wait until rising_edge(clk);
		wait for CLK_PERIOD * (5 - 1);
		wait for 100 ps;
		global_reset <= '0';

		--step 2 & 3
        s_axi_awaddr_in <= SPI_CLK_DIV_REG;
        s_axi_wdata_in <= (7 downto 0 => 8d"2", others => '0');
        s_axi_wstrb_in <= (0 => '1', others => '0');
        start_write <= '1';
        wait until rising_edge(clk);
        wait for 100 ps;
        start_write <= '0';
        wait until busy_write /= '1';
        wait for 100 ps;

        s_axi_awaddr_in <= SPI_TX_REG;
        s_axi_wdata_in <= (15 downto 0 => 16x"A5C3", others => '0');
        s_axi_wstrb_in <= (1 downto 0 => 2x"3", others => '0');
        start_write <= '1';
        wait until rising_edge(clk);
        wait for 100 ps;
        start_write <= '0';
        wait until busy_write /= '1';
        wait for 100 ps;
        
        s_axi_awaddr_in <= SPI_CTRL_REG;
        s_axi_wdata_in <= (1 downto 0 => 2x"3", others => '0');
        s_axi_wstrb_in <= (0 => '1', others => '0');
        start_write <= '1';
        wait until rising_edge(clk);
        wait for 100 ps;
        start_write <= '0';
        
		for i in 15 downto 0 loop
			wait until falling_edge(sclk);
			wait for 100 ps;
			miso <= MISO_FRAME(i);
		end loop;

		--step 4
        s_axi_araddr_in <= SPI_STATUS_REG;
        start_read <= '1';
        wait until rising_edge(clk);
        wait for 100 ps;
        start_read <= '0';
        wait until read_valid = '1';
        wait for 100 ps;
		if (s_axi_rdata_out(0) /= '1') then
            start_read <= '1';
            wait until rising_edge(clk);
            wait for 100 ps;
            wait until (s_axi_rdata_out(0) = '1') for CLK_PERIOD * 100;
            if (s_axi_rdata_out(0) /= '1') then
                report "Test Error: A stimuli, the signal ""busy"" is not activating";
                finish;
            end if;
            start_read <= '0';
            wait until busy_read /= '1';
            wait for 100 ps;
		end if;

        s_axi_awaddr_in <= SPI_CTRL_REG;
        s_axi_wdata_in <= (1 downto 0 => 2x"3", others => '0');
        s_axi_wstrb_in <= (0 => '1', others => '0');
        start_write <= '1';
        wait until rising_edge(clk);
        wait for 100 ps;
        start_write <= '0';
        wait until busy_write /= '1';
        wait for 100 ps;


        s_axi_araddr_in <= SPI_STATUS_REG;
        start_read <= '1';
        wait until rising_edge(clk);
        wait for 100 ps;
        start_read <= '0';
        wait until read_valid = '1';
        wait for 100 ps;
		if (s_axi_rdata_out(0) /= '0') then
            start_read <= '1';
            wait until rising_edge(clk);
            wait for 100 ps;
            wait until (s_axi_rdata_out(0) = '0') for CLK_PERIOD * 100;
            if (s_axi_rdata_out(0) /= '0') then
                report "Test Error: A stimuli, the signal ""busy"" is not toggling";
                finish;
            end if;
            start_read <= '0';
            wait until busy_read /= '1';
            wait for 100 ps;
		end if;

		wait until rising_edge(clk);
		wait for CLK_PERIOD * (5-1);
		wait for 100 ps;

		--step 5
		for i in 0 to 1 loop
            s_axi_awaddr_in <= SPI_CTRL_REG;
            s_axi_wdata_in <= (1 downto 0 => 2x"3", others => '0');
            s_axi_wstrb_in <= (0 => '1', others => '0');
            start_write <= '1';
            wait until rising_edge(clk);
            wait for 100 ps;
            start_write <= '0';

			for i in 15 downto 0 loop
				wait until falling_edge(sclk);
				wait for 100 ps;
				miso <= MISO_FRAME(i);
			end loop;
			
			wait until rising_edge(sclk);
			wait for 100 ps;
			wait until rising_edge(clk);
			wait for CLK_PERIOD * (5-1);
			wait for 100 ps;
		end loop;

		--step 6
        s_axi_awaddr_in <= SPI_CTRL_REG;
        s_axi_wdata_in <= (0 => '1', others => '0');
        s_axi_wstrb_in <= (0 => '1', others => '0');
        start_write <= '1';
        wait until rising_edge(clk);
        wait for 100 ps;
        start_write <= '0';
        wait until busy_write /= '1';
        wait for 100 ps;	

		wait for CLK_PERIOD * (5-1);
		wait for 100 ps;
		finish;
	end process;

end Behavioral;
