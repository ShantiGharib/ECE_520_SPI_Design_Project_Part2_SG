---------------------------------------------------------------------------------- 
-- Author: Shanti Gharib
-- 
-- Create Date: 04/28/2026 12:05:57 PM
-- Design Name: AXI_Read_FSM
-- Module Name: AXI_Read_FSM - Behavioral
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

entity AXI_Read_FSM is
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
        s_axi_araddr_in  : in  std_logic_vector(AXI_ADDR_BIT_WIDTH-1 downto 0); --RAC address
        s_axi_araddr_out : out std_logic_vector(AXI_ADDR_BIT_WIDTH-1 downto 0) := (others => '0'); --RAC address
        -------------------------------------------------------------------------------------------------------------
        s_axi_rdata_in  : in  std_logic_vector(AXI_DATA_BIT_WIDTH-1 downto 0);
        s_axi_rdata_out : out std_logic_vector(AXI_DATA_BIT_WIDTH-1 downto 0);
        read_valid : out std_logic := '0';
        -----------Port Directions Opposite of Usual(NOT a mistake, this entity drives these signals for ethernet_controller)--------------
        s_axi_arvalid : out std_logic := '0'; --RAC valid
        s_axi_rvalid  : in  std_logic; --RDC valid
                                                                        
        s_axi_rready  : out std_logic := '0'; --RDC ready
        s_axi_arready : in  std_logic; --RAC ready
        
        s_axi_rresp : in std_logic_vector(1 downto 0) --RDC response code(0x0-0x3) : 00(successful), 10(IP error), 11(Bad Address), 01(code unused)
        -----------------------------------------------------------------------------------------------------------------------------------
    );
end AXI_Read_FSM;

architecture Behavioral of AXI_Read_FSM is
    type READ_FSM is (READ_IDLE, READ_IN_PROGRESS);
    type AXI_AR_FSM is (SET_ARADDR_AND_ASSERT_ARVALID, WAIT_UNTIL_ARREADY_TO_DEASSERT_ARVALID, AR_FSM_IDLE);
    type AXI_A_FSM is (WAIT_UNTIL_RVALID_TO_ASSERT_RREADY, WAIT_UNTIL_NOT_RVALID_TO_DEASSERT_RREADY_AND_RESTART_FSMS);
    
    signal curr_axi_ar_state : AXI_AR_FSM := SET_ARADDR_AND_ASSERT_ARVALID;
    signal curr_axi_a_state  : AXI_A_FSM  := WAIT_UNTIL_RVALID_TO_ASSERT_RREADY;
begin

    READ_STATE : process(clk)
        variable curr_read_state_var : READ_FSM := READ_IDLE;
    begin
        if (rising_edge(clk)) then
            read_valid <= '0';
            if (reset = '1') then
                curr_read_state_var := READ_IDLE;
                busy <= '0';
            else
                if (curr_read_state_var = READ_IDLE and start = '1') then
                    curr_read_state_var := READ_IN_PROGRESS; --variables update immediately
                    busy <= '1';
                end if;
                
                if (curr_read_state_var = READ_IN_PROGRESS) then
                    case curr_axi_ar_state is
                        when SET_ARADDR_AND_ASSERT_ARVALID =>
                            s_axi_araddr_out <= s_axi_araddr_in;
                            s_axi_arvalid <= '1';
                            curr_axi_ar_state <= WAIT_UNTIL_ARREADY_TO_DEASSERT_ARVALID;
    
                        when WAIT_UNTIL_ARREADY_TO_DEASSERT_ARVALID =>
                            if (s_axi_arready = '1') then
                                s_axi_arvalid <= '0';
                                curr_axi_ar_state <= AR_FSM_IDLE;
                            end if;
    
                        when others =>
                            --leave empty
                    end case;
    
                    case curr_axi_a_state is
                        when WAIT_UNTIL_RVALID_TO_ASSERT_RREADY =>
                            if (s_axi_rvalid = '1') then
                                s_axi_rready <= '1';
                                s_axi_rdata_out <= s_axi_rdata_in;
                                read_valid <= '1';
                                curr_axi_a_state <= WAIT_UNTIL_NOT_RVALID_TO_DEASSERT_RREADY_AND_RESTART_FSMS;
                            end if;
    
                        when WAIT_UNTIL_NOT_RVALID_TO_DEASSERT_RREADY_AND_RESTART_FSMS =>
                            if (s_axi_rvalid = '0') then
                                s_axi_rready <= '0';
                                curr_axi_ar_state <= SET_ARADDR_AND_ASSERT_ARVALID;
                                curr_axi_a_state  <= WAIT_UNTIL_RVALID_TO_ASSERT_RREADY;
                                
                                curr_read_state_var := READ_IDLE;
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