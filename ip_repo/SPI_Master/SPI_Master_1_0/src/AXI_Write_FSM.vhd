---------------------------------------------------------------------------------- 
-- Author: Shanti Gharib
-- 
-- Create Date: 04/28/2026 12:05:57 PM
-- Design Name: AXI_Write_FSM
-- Module Name: AXI_Write_FSM - Behavioral
-- Project Name: Ethernet 100 Mb/s Interface Implementation
-- Target Devices: Zybo Z7-20 
-- File Description: 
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

entity AXI_Write_FSM is
    generic (
        AXI_ADDR_BIT_WIDTH : integer := 8;
        AXI_DATA_BIT_WIDTH : integer := 32
    );
    port (
        clk, start, --brings FSM out of idle state
        reset : in  std_logic;
        busy  : out std_logic := '0'; --ignores inputs when this signal is asserted
        
        --------controlling component should relay their version of the below signals to this entity-----------------
        --          entity will relay these signals to the IP block facilitating the timing of signal transfer
        s_axi_awaddr_in : in std_logic_vector(AXI_ADDR_BIT_WIDTH-1 downto 0); --WAC address
        s_axi_wdata_in  : in std_logic_vector(AXI_DATA_BIT_WIDTH-1 downto 0); --WDC data
        s_axi_wstrb_in  : in std_logic_vector((AXI_DATA_BIT_WIDTH/8)-1 downto 0); --WDC byte strobes
        -------------------------------------------------------------------------------------------------------------

        ----------------------relay these signals below to the IP block------------------------------------------------
        s_axi_awaddr_out : out std_logic_vector(AXI_ADDR_BIT_WIDTH-1 downto 0)  := (others => '0'); --WAC address
        s_axi_wdata_out : out std_logic_vector(AXI_DATA_BIT_WIDTH-1 downto 0)  := (others => '0'); --WDC data
        s_axi_wstrb_out : out std_logic_vector( (AXI_DATA_BIT_WIDTH/8)-1 downto 0) := (others => '0');  --WDC byte strobes (ex. "1100" allows writing to bits 16:31)
        ---------------------------------------------------------------------------------------------------------------
        
        -----------Port Directions Opposite of Usual(NOT a mistake, this entity drives these signals for ethernet_controller)--------------
        s_axi_awvalid : out std_logic := '0'; --WAC valid
        s_axi_wvalid  : out std_logic := '0'; --WDC valid
        s_axi_bvalid  : in  std_logic; --WRC valid
                                                                        
        s_axi_awready : in  std_logic; --WAC ready
        s_axi_wready  : in  std_logic; --WDC ready
        s_axi_bready  : out std_logic := '0'; --WRC ready
        
        s_axi_bresp   : in  std_logic_vector(1 downto 0) --WRC response code(0x0-0x3) : 00(successful), 10(IP error), 11(Bad Address), 01(code unused)
        -----------------------------------------------------------------------------------------------------------------------------------
    );
end AXI_Write_FSM;

architecture Behavioral of AXI_Write_FSM is    
    type WRITE_FSM is (WRITE_IDLE, WRITE_IN_PROGRESS);
    type AXI_AW_FSM is (SET_AWADDR_AND_ASSERT_AWVALID, WAIT_UNTIL_AWREADY_TO_DEASSERT_AWVALID, AW_FSM_IDLE);
    type AXI_W_FSM  is (SET_WDATA_WSTRB_AND_ASSERT_WVALID, WAIT_UNTIL_WREADY_TO_DEASSERT_WVALID, W_FSM_IDLE);
    type AXI_B_FSM is (WAIT_UNTIL_BVALID_TO_ASSERT_BREADY, WAIT_UNTIL_NOT_BVALID_TO_DEASSERT_BREADY_AND_RESTART_FSMS);
    
    signal curr_axi_aw_state : AXI_AW_FSM := SET_AWADDR_AND_ASSERT_AWVALID;
    signal curr_axi_w_state  : AXI_W_FSM  := SET_WDATA_WSTRB_AND_ASSERT_WVALID;
    signal curr_axi_b_state  : AXI_B_FSM  := WAIT_UNTIL_BVALID_TO_ASSERT_BREADY;
begin

    WRITE_STATE : process(clk)
        variable curr_write_state_var : WRITE_FSM  := WRITE_IDLE;
    begin
        if (rising_edge(clk)) then
            if (reset = '1') then
                curr_write_state_var := WRITE_IDLE;
                busy <= '0';
            else
                if (curr_write_state_var = WRITE_IDLE and start = '1') then
                    curr_write_state_var := WRITE_IN_PROGRESS; --variables update immediately
                    busy <= '1';
                end if;
                
                if (curr_write_state_var = WRITE_IN_PROGRESS) then
                    case curr_axi_aw_state is
                        when SET_AWADDR_AND_ASSERT_AWVALID =>
                            s_axi_awaddr_out <= s_axi_awaddr_in;
                            s_axi_awvalid <= '1';
                            curr_axi_aw_state <= WAIT_UNTIL_AWREADY_TO_DEASSERT_AWVALID;
                        
                        when WAIT_UNTIL_AWREADY_TO_DEASSERT_AWVALID =>
                            if (s_axi_awready = '1') then
                                s_axi_awvalid <= '0';
                                curr_axi_aw_state <= AW_FSM_IDLE;
                            end if;
                        
                        when others =>
                            --leave empty
                    end case;
                    
                    case curr_axi_w_state is
                        when SET_WDATA_WSTRB_AND_ASSERT_WVALID =>
                            s_axi_wdata_out <= s_axi_wdata_in;
                            s_axi_wstrb_out <= s_axi_wstrb_in;
                            s_axi_wvalid <= '1';
                            curr_axi_w_state <= WAIT_UNTIL_WREADY_TO_DEASSERT_WVALID;
    
                        when WAIT_UNTIL_WREADY_TO_DEASSERT_WVALID =>
                            if (s_axi_wready = '1') then
                                s_axi_wvalid <= '0';
                                curr_axi_w_state <= W_FSM_IDLE;
                            end if;
    
                        when others =>
                            --leave empty
                    end case;
                    
                    case curr_axi_b_state is
                        when WAIT_UNTIL_BVALID_TO_ASSERT_BREADY =>
                            if (s_axi_bvalid = '1') then
                                s_axi_bready <= '1';
                                curr_axi_b_state <= WAIT_UNTIL_NOT_BVALID_TO_DEASSERT_BREADY_AND_RESTART_FSMS;
                            end if;
                            
                        when WAIT_UNTIL_NOT_BVALID_TO_DEASSERT_BREADY_AND_RESTART_FSMS =>
                            if (s_axi_bvalid = '0') then
                                s_axi_bready <= '0';
                                curr_axi_aw_state <= SET_AWADDR_AND_ASSERT_AWVALID;
                                curr_axi_w_state  <= SET_WDATA_WSTRB_AND_ASSERT_WVALID;
                                curr_axi_b_state  <= WAIT_UNTIL_BVALID_TO_ASSERT_BREADY;
                                
                                curr_write_state_var := WRITE_IDLE;
                                busy <= '0';
                            end if;
                        
                        when others =>
                            --leave empty
                    end case;
    
                end if;
            end if;
        end if;
    end process;

end Behavioral;