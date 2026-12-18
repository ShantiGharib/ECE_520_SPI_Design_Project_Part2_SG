-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.2 (win64) Build 4029153 Fri Oct 13 20:14:34 MDT 2023
-- Date        : Wed Dec 16 14:22:27 2026
-- Host        : Shanti_PC running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/Shanti/Desktop/Design_Project_Part2/Design_Project_Part2.gen/sources_1/bd/design_1/ip/design_1_SPI_Master_0_0/design_1_SPI_Master_0_0_sim_netlist.vhdl
-- Design      : design_1_SPI_Master_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_SPI_Master_0_0_spi_clk_div is
  port (
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    internal_fall_en_reg_0 : out STD_LOGIC;
    internal_rise_en : out STD_LOGIC;
    fall_en : out STD_LOGIC;
    rise_en : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    internal_rise_en_reg_0 : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    SPI_STATUS_REG : in STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_SPI_Master_0_0_spi_clk_div : entity is "spi_clk_div";
end design_1_SPI_Master_0_0_spi_clk_div;

architecture STRUCTURE of design_1_SPI_Master_0_0_spi_clk_div is
  signal \^co\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal internal_fall_en1_carry_i_1_n_0 : STD_LOGIC;
  signal internal_fall_en1_carry_i_2_n_0 : STD_LOGIC;
  signal internal_fall_en1_carry_i_3_n_0 : STD_LOGIC;
  signal internal_fall_en1_carry_i_4_n_0 : STD_LOGIC;
  signal internal_fall_en1_carry_i_5_n_0 : STD_LOGIC;
  signal internal_fall_en1_carry_i_6_n_0 : STD_LOGIC;
  signal internal_fall_en1_carry_i_7_n_0 : STD_LOGIC;
  signal internal_fall_en1_carry_i_8_n_0 : STD_LOGIC;
  signal internal_fall_en1_carry_n_1 : STD_LOGIC;
  signal internal_fall_en1_carry_n_2 : STD_LOGIC;
  signal internal_fall_en1_carry_n_3 : STD_LOGIC;
  signal internal_fall_en_i_1_n_0 : STD_LOGIC;
  signal \^internal_fall_en_reg_0\ : STD_LOGIC;
  signal \^internal_rise_en\ : STD_LOGIC;
  signal internal_rise_en_i_1_n_0 : STD_LOGIC;
  signal phase_bit : STD_LOGIC;
  signal phase_bit_i_1_n_0 : STD_LOGIC;
  signal plusOp : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \spi_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \spi_counter[7]_i_3_n_0\ : STD_LOGIC;
  signal spi_counter_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_internal_fall_en1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of internal_fall_en1_carry : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of internal_fall_en_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of internal_rise_en_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \receive_shift_register[15]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of sclk_i_3 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \spi_counter[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \spi_counter[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \spi_counter[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \spi_counter[4]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \spi_counter[6]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \spi_counter[7]_i_2\ : label is "soft_lutpair2";
begin
  CO(0) <= \^co\(0);
  internal_fall_en_reg_0 <= \^internal_fall_en_reg_0\;
  internal_rise_en <= \^internal_rise_en\;
internal_fall_en1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \^co\(0),
      CO(2) => internal_fall_en1_carry_n_1,
      CO(1) => internal_fall_en1_carry_n_2,
      CO(0) => internal_fall_en1_carry_n_3,
      CYINIT => '0',
      DI(3) => internal_fall_en1_carry_i_1_n_0,
      DI(2) => internal_fall_en1_carry_i_2_n_0,
      DI(1) => internal_fall_en1_carry_i_3_n_0,
      DI(0) => internal_fall_en1_carry_i_4_n_0,
      O(3 downto 0) => NLW_internal_fall_en1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => internal_fall_en1_carry_i_5_n_0,
      S(2) => internal_fall_en1_carry_i_6_n_0,
      S(1) => internal_fall_en1_carry_i_7_n_0,
      S(0) => internal_fall_en1_carry_i_8_n_0
    );
internal_fall_en1_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => Q(6),
      I1 => spi_counter_reg(6),
      I2 => spi_counter_reg(7),
      I3 => Q(7),
      O => internal_fall_en1_carry_i_1_n_0
    );
internal_fall_en1_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => Q(4),
      I1 => spi_counter_reg(4),
      I2 => spi_counter_reg(5),
      I3 => Q(5),
      O => internal_fall_en1_carry_i_2_n_0
    );
internal_fall_en1_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => Q(2),
      I1 => spi_counter_reg(2),
      I2 => spi_counter_reg(3),
      I3 => Q(3),
      O => internal_fall_en1_carry_i_3_n_0
    );
internal_fall_en1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => Q(0),
      I1 => spi_counter_reg(0),
      I2 => spi_counter_reg(1),
      I3 => Q(1),
      O => internal_fall_en1_carry_i_4_n_0
    );
internal_fall_en1_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(6),
      I1 => spi_counter_reg(6),
      I2 => Q(7),
      I3 => spi_counter_reg(7),
      O => internal_fall_en1_carry_i_5_n_0
    );
internal_fall_en1_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(4),
      I1 => spi_counter_reg(4),
      I2 => Q(5),
      I3 => spi_counter_reg(5),
      O => internal_fall_en1_carry_i_6_n_0
    );
internal_fall_en1_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(2),
      I1 => spi_counter_reg(2),
      I2 => Q(3),
      I3 => spi_counter_reg(3),
      O => internal_fall_en1_carry_i_7_n_0
    );
internal_fall_en1_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(0),
      I1 => spi_counter_reg(0),
      I2 => Q(1),
      I3 => spi_counter_reg(1),
      O => internal_fall_en1_carry_i_8_n_0
    );
internal_fall_en_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00001000"
    )
        port map (
      I0 => phase_bit,
      I1 => \^co\(0),
      I2 => SPI_STATUS_REG(0),
      I3 => s00_axi_aresetn,
      I4 => internal_rise_en_reg_0,
      O => internal_fall_en_i_1_n_0
    );
internal_fall_en_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => internal_fall_en_i_1_n_0,
      Q => \^internal_fall_en_reg_0\,
      R => '0'
    );
internal_rise_en_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => phase_bit,
      I1 => \^co\(0),
      I2 => internal_rise_en_reg_0,
      I3 => s00_axi_aresetn,
      I4 => SPI_STATUS_REG(0),
      O => internal_rise_en_i_1_n_0
    );
internal_rise_en_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => internal_rise_en_i_1_n_0,
      Q => \^internal_rise_en\,
      R => '0'
    );
phase_bit_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00009000"
    )
        port map (
      I0 => phase_bit,
      I1 => \^co\(0),
      I2 => SPI_STATUS_REG(0),
      I3 => s00_axi_aresetn,
      I4 => internal_rise_en_reg_0,
      O => phase_bit_i_1_n_0
    );
phase_bit_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => phase_bit_i_1_n_0,
      Q => phase_bit,
      R => '0'
    );
\receive_shift_register[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^internal_rise_en\,
      I1 => SPI_STATUS_REG(0),
      O => rise_en
    );
sclk_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^internal_fall_en_reg_0\,
      I1 => SPI_STATUS_REG(0),
      O => fall_en
    );
\spi_counter[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => spi_counter_reg(0),
      O => \spi_counter[0]_i_1_n_0\
    );
\spi_counter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => spi_counter_reg(0),
      I1 => spi_counter_reg(1),
      O => plusOp(1)
    );
\spi_counter[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => spi_counter_reg(0),
      I1 => spi_counter_reg(1),
      I2 => spi_counter_reg(2),
      O => plusOp(2)
    );
\spi_counter[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => spi_counter_reg(1),
      I1 => spi_counter_reg(0),
      I2 => spi_counter_reg(2),
      I3 => spi_counter_reg(3),
      O => plusOp(3)
    );
\spi_counter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => spi_counter_reg(2),
      I1 => spi_counter_reg(0),
      I2 => spi_counter_reg(1),
      I3 => spi_counter_reg(3),
      I4 => spi_counter_reg(4),
      O => plusOp(4)
    );
\spi_counter[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => spi_counter_reg(3),
      I1 => spi_counter_reg(1),
      I2 => spi_counter_reg(0),
      I3 => spi_counter_reg(2),
      I4 => spi_counter_reg(4),
      I5 => spi_counter_reg(5),
      O => plusOp(5)
    );
\spi_counter[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \spi_counter[7]_i_3_n_0\,
      I1 => spi_counter_reg(6),
      O => plusOp(6)
    );
\spi_counter[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \spi_counter[7]_i_3_n_0\,
      I1 => spi_counter_reg(6),
      I2 => spi_counter_reg(7),
      O => plusOp(7)
    );
\spi_counter[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => spi_counter_reg(5),
      I1 => spi_counter_reg(3),
      I2 => spi_counter_reg(1),
      I3 => spi_counter_reg(0),
      I4 => spi_counter_reg(2),
      I5 => spi_counter_reg(4),
      O => \spi_counter[7]_i_3_n_0\
    );
\spi_counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \spi_counter[0]_i_1_n_0\,
      Q => spi_counter_reg(0),
      R => SR(0)
    );
\spi_counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(1),
      Q => spi_counter_reg(1),
      R => SR(0)
    );
\spi_counter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(2),
      Q => spi_counter_reg(2),
      R => SR(0)
    );
\spi_counter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(3),
      Q => spi_counter_reg(3),
      R => SR(0)
    );
\spi_counter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(4),
      Q => spi_counter_reg(4),
      R => SR(0)
    );
\spi_counter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(5),
      Q => spi_counter_reg(5),
      R => SR(0)
    );
\spi_counter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(6),
      Q => spi_counter_reg(6),
      R => SR(0)
    );
\spi_counter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(7),
      Q => spi_counter_reg(7),
      R => SR(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_SPI_Master_0_0_spi_cs_ctrl is
  port (
    cs_n : out STD_LOGIC;
    cs_n_reg_0 : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_SPI_Master_0_0_spi_cs_ctrl : entity is "spi_cs_ctrl";
end design_1_SPI_Master_0_0_spi_cs_ctrl;

architecture STRUCTURE of design_1_SPI_Master_0_0_spi_cs_ctrl is
begin
cs_n_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => cs_n_reg_0,
      Q => cs_n,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_SPI_Master_0_0_spi_fsm is
  port (
    assert_cs : out STD_LOGIC;
    sclk : out STD_LOGIC;
    SPI_STATUS_REG : out STD_LOGIC_VECTOR ( 1 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk_div_en_reg_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    load_reg_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    load_reg_1 : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    cs_n_reg : in STD_LOGIC;
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    \transmit_shift_register_reg[15]\ : in STD_LOGIC;
    internal_rise_en : in STD_LOGIC;
    rise_en : in STD_LOGIC;
    cs_n : in STD_LOGIC;
    load_reg_2 : in STD_LOGIC;
    start : in STD_LOGIC;
    \transmit_shift_register_reg[15]_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 14 downto 0 );
    fall_en : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_SPI_Master_0_0_spi_fsm : entity is "spi_fsm";
end design_1_SPI_Master_0_0_spi_fsm;

architecture STRUCTURE of design_1_SPI_Master_0_0_spi_fsm is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \FSM_onehot_curr_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_curr_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_curr_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_curr_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_curr_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_curr_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_curr_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \^spi_status_reg\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^assert_cs\ : STD_LOGIC;
  signal clk_div_en_i_1_n_0 : STD_LOGIC;
  signal clk_div_en_i_2_n_0 : STD_LOGIC;
  signal clk_div_en_i_3_n_0 : STD_LOGIC;
  signal counter : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \counter[3]_i_1_n_0\ : STD_LOGIC;
  signal \counter[3]_i_3_n_0\ : STD_LOGIC;
  signal counter_0 : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal deassert_cs_i_1_n_0 : STD_LOGIC;
  signal latch_rx_i_1_n_0 : STD_LOGIC;
  signal load_i_1_n_0 : STD_LOGIC;
  signal \^sclk\ : STD_LOGIC;
  signal sclk_i_2_n_0 : STD_LOGIC;
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_curr_state_reg[0]\ : label is "idle_st:001,transfer_st:010,done_st:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_curr_state_reg[1]\ : label is "idle_st:001,transfer_st:010,done_st:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_curr_state_reg[2]\ : label is "idle_st:001,transfer_st:010,done_st:100,";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of clk_div_en_i_2 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \counter[1]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \counter[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \counter[3]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \counter[3]_i_3\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of load_i_1 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \transmit_shift_register[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \transmit_shift_register[10]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \transmit_shift_register[11]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \transmit_shift_register[12]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \transmit_shift_register[13]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \transmit_shift_register[14]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \transmit_shift_register[15]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \transmit_shift_register[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \transmit_shift_register[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \transmit_shift_register[3]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \transmit_shift_register[4]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \transmit_shift_register[5]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \transmit_shift_register[6]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \transmit_shift_register[7]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \transmit_shift_register[8]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \transmit_shift_register[9]_i_1\ : label is "soft_lutpair13";
begin
  E(0) <= \^e\(0);
  SPI_STATUS_REG(1 downto 0) <= \^spi_status_reg\(1 downto 0);
  assert_cs <= \^assert_cs\;
  sclk <= \^sclk\;
\FSM_onehot_curr_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAEEE"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[2]\,
      I1 => \FSM_onehot_curr_state_reg_n_0_[0]\,
      I2 => load_reg_2,
      I3 => start,
      I4 => \FSM_onehot_curr_state[2]_i_2_n_0\,
      O => \FSM_onehot_curr_state[0]_i_1_n_0\
    );
\FSM_onehot_curr_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCCCDDDDCCCCC888"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[2]\,
      I1 => \FSM_onehot_curr_state_reg_n_0_[0]\,
      I2 => load_reg_2,
      I3 => start,
      I4 => \FSM_onehot_curr_state[2]_i_2_n_0\,
      I5 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      O => \FSM_onehot_curr_state[1]_i_1_n_0\
    );
\FSM_onehot_curr_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAA8888888"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_curr_state_reg_n_0_[2]\,
      I2 => \FSM_onehot_curr_state_reg_n_0_[0]\,
      I3 => load_reg_2,
      I4 => start,
      I5 => \FSM_onehot_curr_state[2]_i_2_n_0\,
      O => \FSM_onehot_curr_state[2]_i_1_n_0\
    );
\FSM_onehot_curr_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I1 => counter(2),
      I2 => counter(3),
      I3 => counter(1),
      I4 => counter(0),
      I5 => rise_en,
      O => \FSM_onehot_curr_state[2]_i_2_n_0\
    );
\FSM_onehot_curr_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_curr_state[0]_i_1_n_0\,
      Q => \FSM_onehot_curr_state_reg_n_0_[0]\,
      S => SR(0)
    );
\FSM_onehot_curr_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_curr_state[1]_i_1_n_0\,
      Q => \FSM_onehot_curr_state_reg_n_0_[1]\,
      R => SR(0)
    );
\FSM_onehot_curr_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_curr_state[2]_i_1_n_0\,
      Q => \FSM_onehot_curr_state_reg_n_0_[2]\,
      R => SR(0)
    );
clk_div_en_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAFFEA00"
    )
        port map (
      I0 => clk_div_en_i_2_n_0,
      I1 => \counter[3]_i_3_n_0\,
      I2 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I3 => clk_div_en_i_3_n_0,
      I4 => \^spi_status_reg\(0),
      O => clk_div_en_i_1_n_0
    );
clk_div_en_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[0]\,
      I1 => load_reg_2,
      I2 => start,
      O => clk_div_en_i_2_n_0
    );
clk_div_en_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFAEAAAAAA"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I2 => \counter[3]_i_3_n_0\,
      I3 => internal_rise_en,
      I4 => \^spi_status_reg\(0),
      I5 => \FSM_onehot_curr_state_reg_n_0_[2]\,
      O => clk_div_en_i_3_n_0
    );
clk_div_en_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => clk_div_en_i_1_n_0,
      Q => \^spi_status_reg\(0),
      R => SR(0)
    );
\counter[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I1 => counter(0),
      O => \counter[0]_i_1_n_0\
    );
\counter[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I1 => counter(1),
      I2 => counter(0),
      O => counter_0(1)
    );
\counter[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I1 => counter(2),
      I2 => counter(1),
      I3 => counter(0),
      O => counter_0(2)
    );
\counter[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAAAAAAA"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[2]\,
      I1 => \^spi_status_reg\(0),
      I2 => internal_rise_en,
      I3 => \counter[3]_i_3_n_0\,
      I4 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      O => \counter[3]_i_1_n_0\
    );
\counter[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28888888"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I1 => counter(3),
      I2 => counter(2),
      I3 => counter(0),
      I4 => counter(1),
      O => counter_0(3)
    );
\counter[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => counter(2),
      I1 => counter(3),
      I2 => counter(1),
      I3 => counter(0),
      O => \counter[3]_i_3_n_0\
    );
\counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \counter[3]_i_1_n_0\,
      D => \counter[0]_i_1_n_0\,
      Q => counter(0),
      R => SR(0)
    );
\counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \counter[3]_i_1_n_0\,
      D => counter_0(1),
      Q => counter(1),
      R => SR(0)
    );
\counter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \counter[3]_i_1_n_0\,
      D => counter_0(2),
      Q => counter(2),
      R => SR(0)
    );
\counter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \counter[3]_i_1_n_0\,
      D => counter_0(3),
      Q => counter(3),
      R => SR(0)
    );
cs_n_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFF4F"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => cs_n,
      I2 => s00_axi_aresetn,
      I3 => cs_n_reg,
      I4 => \^spi_status_reg\(1),
      O => load_reg_1
    );
deassert_cs_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CC00DD55CC008C00"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I2 => \counter[3]_i_3_n_0\,
      I3 => rise_en,
      I4 => \FSM_onehot_curr_state_reg_n_0_[2]\,
      I5 => \^spi_status_reg\(1),
      O => deassert_cs_i_1_n_0
    );
deassert_cs_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => deassert_cs_i_1_n_0,
      Q => \^spi_status_reg\(1),
      R => SR(0)
    );
latch_rx_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D5D5555580C00000"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[2]\,
      I1 => \^spi_status_reg\(0),
      I2 => internal_rise_en,
      I3 => \counter[3]_i_3_n_0\,
      I4 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I5 => \^e\(0),
      O => latch_rx_i_1_n_0
    );
latch_rx_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => latch_rx_i_1_n_0,
      Q => \^e\(0),
      R => SR(0)
    );
load_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D555C000"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I1 => start,
      I2 => load_reg_2,
      I3 => \FSM_onehot_curr_state_reg_n_0_[0]\,
      I4 => \^assert_cs\,
      O => load_i_1_n_0
    );
load_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => load_i_1_n_0,
      Q => \^assert_cs\,
      R => SR(0)
    );
sclk_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFBFFFFFEEAA"
    )
        port map (
      I0 => \FSM_onehot_curr_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_curr_state_reg_n_0_[1]\,
      I2 => fall_en,
      I3 => rise_en,
      I4 => \FSM_onehot_curr_state_reg_n_0_[2]\,
      I5 => \^sclk\,
      O => sclk_i_2_n_0
    );
sclk_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sclk_i_2_n_0,
      Q => \^sclk\,
      S => SR(0)
    );
\spi_counter[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F7FF"
    )
        port map (
      I0 => \^spi_status_reg\(0),
      I1 => s00_axi_aresetn,
      I2 => cs_n_reg,
      I3 => CO(0),
      O => clk_div_en_reg_0(0)
    );
\transmit_shift_register[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => \transmit_shift_register_reg[15]_0\(0),
      O => D(0)
    );
\transmit_shift_register[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(10),
      I1 => \^assert_cs\,
      I2 => Q(9),
      O => D(10)
    );
\transmit_shift_register[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(11),
      I1 => \^assert_cs\,
      I2 => Q(10),
      O => D(11)
    );
\transmit_shift_register[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(12),
      I1 => \^assert_cs\,
      I2 => Q(11),
      O => D(12)
    );
\transmit_shift_register[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(13),
      I1 => \^assert_cs\,
      I2 => Q(12),
      O => D(13)
    );
\transmit_shift_register[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(14),
      I1 => \^assert_cs\,
      I2 => Q(13),
      O => D(14)
    );
\transmit_shift_register[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => \^spi_status_reg\(0),
      I2 => \transmit_shift_register_reg[15]\,
      O => load_reg_0(0)
    );
\transmit_shift_register[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(15),
      I1 => \^assert_cs\,
      I2 => Q(14),
      O => D(15)
    );
\transmit_shift_register[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(1),
      I1 => \^assert_cs\,
      I2 => Q(0),
      O => D(1)
    );
\transmit_shift_register[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(2),
      I1 => \^assert_cs\,
      I2 => Q(1),
      O => D(2)
    );
\transmit_shift_register[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(3),
      I1 => \^assert_cs\,
      I2 => Q(2),
      O => D(3)
    );
\transmit_shift_register[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(4),
      I1 => \^assert_cs\,
      I2 => Q(3),
      O => D(4)
    );
\transmit_shift_register[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(5),
      I1 => \^assert_cs\,
      I2 => Q(4),
      O => D(5)
    );
\transmit_shift_register[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(6),
      I1 => \^assert_cs\,
      I2 => Q(5),
      O => D(6)
    );
\transmit_shift_register[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(7),
      I1 => \^assert_cs\,
      I2 => Q(6),
      O => D(7)
    );
\transmit_shift_register[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(8),
      I1 => \^assert_cs\,
      I2 => Q(7),
      O => D(8)
    );
\transmit_shift_register[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\(9),
      I1 => \^assert_cs\,
      I2 => Q(8),
      O => D(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_SPI_Master_0_0_spi_shift_reg is
  port (
    mosi : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \transmit_shift_register_reg[14]_0\ : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    \transmit_shift_register_reg[15]_0\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    sel0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    SPI_STATUS_REG : in STD_LOGIC_VECTOR ( 1 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \axi_rdata_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \axi_rdata_reg[1]\ : in STD_LOGIC;
    mosi_reg_0 : in STD_LOGIC;
    assert_cs : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    \transmit_shift_register_reg[15]_1\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \receive_shift_register_reg[15]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    miso : in STD_LOGIC;
    \rx_data_reg[15]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_SPI_Master_0_0_spi_shift_reg : entity is "spi_shift_reg";
end design_1_SPI_Master_0_0_spi_shift_reg;

architecture STRUCTURE of design_1_SPI_Master_0_0_spi_shift_reg is
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal data5 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^mosi\ : STD_LOGIC;
  signal mosi_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal receive_shift_register : STD_LOGIC_VECTOR ( 15 downto 0 );
begin
  SR(0) <= \^sr\(0);
  mosi <= \^mosi\;
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8888888"
    )
        port map (
      I0 => \axi_rdata[0]_i_2_n_0\,
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => SPI_STATUS_REG(0),
      I4 => sel0(0),
      O => D(0)
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => Q(0),
      I1 => sel0(1),
      I2 => data5(0),
      I3 => sel0(0),
      I4 => \axi_rdata_reg[15]\(0),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => sel0(2),
      I1 => sel0(1),
      I2 => data5(10),
      I3 => sel0(0),
      I4 => \axi_rdata_reg[15]\(10),
      O => D(10)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00C000AF"
    )
        port map (
      I0 => \axi_rdata_reg[15]\(11),
      I1 => data5(11),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      O => D(11)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => sel0(2),
      I1 => sel0(1),
      I2 => data5(12),
      I3 => sel0(0),
      I4 => \axi_rdata_reg[15]\(12),
      O => D(12)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00C000AF"
    )
        port map (
      I0 => \axi_rdata_reg[15]\(13),
      I1 => data5(13),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      O => D(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => sel0(2),
      I1 => sel0(1),
      I2 => data5(14),
      I3 => sel0(0),
      I4 => \axi_rdata_reg[15]\(14),
      O => D(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00C000AF"
    )
        port map (
      I0 => \axi_rdata_reg[15]\(15),
      I1 => data5(15),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      O => D(15)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8B88888BB88BBBB"
    )
        port map (
      I0 => \axi_rdata[1]_i_2_n_0\,
      I1 => sel0(2),
      I2 => SPI_STATUS_REG(1),
      I3 => \axi_rdata_reg[1]\,
      I4 => sel0(1),
      I5 => sel0(0),
      O => D(1)
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => Q(1),
      I1 => sel0(1),
      I2 => data5(1),
      I3 => sel0(0),
      I4 => \axi_rdata_reg[15]\(1),
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0AA8080000A808"
    )
        port map (
      I0 => sel0(2),
      I1 => \axi_rdata_reg[15]\(2),
      I2 => sel0(0),
      I3 => data5(2),
      I4 => sel0(1),
      I5 => Q(2),
      O => D(2)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CC00AA00F0FF"
    )
        port map (
      I0 => Q(3),
      I1 => data5(3),
      I2 => \axi_rdata_reg[15]\(3),
      I3 => sel0(2),
      I4 => sel0(1),
      I5 => sel0(0),
      O => D(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0AA8080000A808"
    )
        port map (
      I0 => sel0(2),
      I1 => \axi_rdata_reg[15]\(4),
      I2 => sel0(0),
      I3 => data5(4),
      I4 => sel0(1),
      I5 => Q(4),
      O => D(4)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CC00AA00F0FF"
    )
        port map (
      I0 => Q(5),
      I1 => data5(5),
      I2 => \axi_rdata_reg[15]\(5),
      I3 => sel0(2),
      I4 => sel0(1),
      I5 => sel0(0),
      O => D(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0AA8080000A808"
    )
        port map (
      I0 => sel0(2),
      I1 => \axi_rdata_reg[15]\(6),
      I2 => sel0(0),
      I3 => data5(6),
      I4 => sel0(1),
      I5 => Q(6),
      O => D(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CC00AA00F0FF"
    )
        port map (
      I0 => Q(7),
      I1 => data5(7),
      I2 => \axi_rdata_reg[15]\(7),
      I3 => sel0(2),
      I4 => sel0(1),
      I5 => sel0(0),
      O => D(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => sel0(2),
      I1 => sel0(1),
      I2 => data5(8),
      I3 => sel0(0),
      I4 => \axi_rdata_reg[15]\(8),
      O => D(8)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00C000AF"
    )
        port map (
      I0 => \axi_rdata_reg[15]\(9),
      I1 => data5(9),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      O => D(9)
    );
mosi_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFBF0080"
    )
        port map (
      I0 => p_0_in,
      I1 => SPI_STATUS_REG(0),
      I2 => mosi_reg_0,
      I3 => assert_cs,
      I4 => \^mosi\,
      O => mosi_i_1_n_0
    );
mosi_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => mosi_i_1_n_0,
      Q => \^mosi\,
      R => \^sr\(0)
    );
\receive_shift_register_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => miso,
      Q => receive_shift_register(0),
      R => \^sr\(0)
    );
\receive_shift_register_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(9),
      Q => receive_shift_register(10),
      R => \^sr\(0)
    );
\receive_shift_register_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(10),
      Q => receive_shift_register(11),
      R => \^sr\(0)
    );
\receive_shift_register_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(11),
      Q => receive_shift_register(12),
      R => \^sr\(0)
    );
\receive_shift_register_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(12),
      Q => receive_shift_register(13),
      R => \^sr\(0)
    );
\receive_shift_register_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(13),
      Q => receive_shift_register(14),
      R => \^sr\(0)
    );
\receive_shift_register_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(14),
      Q => receive_shift_register(15),
      R => \^sr\(0)
    );
\receive_shift_register_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(0),
      Q => receive_shift_register(1),
      R => \^sr\(0)
    );
\receive_shift_register_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(1),
      Q => receive_shift_register(2),
      R => \^sr\(0)
    );
\receive_shift_register_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(2),
      Q => receive_shift_register(3),
      R => \^sr\(0)
    );
\receive_shift_register_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(3),
      Q => receive_shift_register(4),
      R => \^sr\(0)
    );
\receive_shift_register_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(4),
      Q => receive_shift_register(5),
      R => \^sr\(0)
    );
\receive_shift_register_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(5),
      Q => receive_shift_register(6),
      R => \^sr\(0)
    );
\receive_shift_register_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(6),
      Q => receive_shift_register(7),
      R => \^sr\(0)
    );
\receive_shift_register_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(7),
      Q => receive_shift_register(8),
      R => \^sr\(0)
    );
\receive_shift_register_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \receive_shift_register_reg[15]_0\(0),
      D => receive_shift_register(8),
      Q => receive_shift_register(9),
      R => \^sr\(0)
    );
\rx_data_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(0),
      Q => data5(0),
      R => \^sr\(0)
    );
\rx_data_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(10),
      Q => data5(10),
      R => \^sr\(0)
    );
\rx_data_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(11),
      Q => data5(11),
      R => \^sr\(0)
    );
\rx_data_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(12),
      Q => data5(12),
      R => \^sr\(0)
    );
\rx_data_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(13),
      Q => data5(13),
      R => \^sr\(0)
    );
\rx_data_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(14),
      Q => data5(14),
      R => \^sr\(0)
    );
\rx_data_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(15),
      Q => data5(15),
      R => \^sr\(0)
    );
\rx_data_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(1),
      Q => data5(1),
      R => \^sr\(0)
    );
\rx_data_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(2),
      Q => data5(2),
      R => \^sr\(0)
    );
\rx_data_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(3),
      Q => data5(3),
      R => \^sr\(0)
    );
\rx_data_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(4),
      Q => data5(4),
      R => \^sr\(0)
    );
\rx_data_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(5),
      Q => data5(5),
      R => \^sr\(0)
    );
\rx_data_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(6),
      Q => data5(6),
      R => \^sr\(0)
    );
\rx_data_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(7),
      Q => data5(7),
      R => \^sr\(0)
    );
\rx_data_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(8),
      Q => data5(8),
      R => \^sr\(0)
    );
\rx_data_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_0\(0),
      D => receive_shift_register(9),
      Q => data5(9),
      R => \^sr\(0)
    );
sclk_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \transmit_shift_register_reg[15]_0\,
      I1 => s00_axi_aresetn,
      O => \^sr\(0)
    );
\transmit_shift_register_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(0),
      Q => \transmit_shift_register_reg[14]_0\(0),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(10),
      Q => \transmit_shift_register_reg[14]_0\(10),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(11),
      Q => \transmit_shift_register_reg[14]_0\(11),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(12),
      Q => \transmit_shift_register_reg[14]_0\(12),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(13),
      Q => \transmit_shift_register_reg[14]_0\(13),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(14),
      Q => \transmit_shift_register_reg[14]_0\(14),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(15),
      Q => p_0_in,
      R => \^sr\(0)
    );
\transmit_shift_register_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(1),
      Q => \transmit_shift_register_reg[14]_0\(1),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(2),
      Q => \transmit_shift_register_reg[14]_0\(2),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(3),
      Q => \transmit_shift_register_reg[14]_0\(3),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(4),
      Q => \transmit_shift_register_reg[14]_0\(4),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(5),
      Q => \transmit_shift_register_reg[14]_0\(5),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(6),
      Q => \transmit_shift_register_reg[14]_0\(6),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(7),
      Q => \transmit_shift_register_reg[14]_0\(7),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(8),
      Q => \transmit_shift_register_reg[14]_0\(8),
      R => \^sr\(0)
    );
\transmit_shift_register_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => \transmit_shift_register_reg[15]_1\(9),
      Q => \transmit_shift_register_reg[14]_0\(9),
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_SPI_Master_0_0_spi_master is
  port (
    mosi : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    sclk : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    \transmit_shift_register_reg[15]\ : in STD_LOGIC;
    \axi_rdata_reg[1]\ : in STD_LOGIC;
    start : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \axi_rdata_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    sel0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    miso : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_SPI_Master_0_0_spi_master : entity is "spi_master";
end design_1_SPI_Master_0_0_spi_master;

architecture STRUCTURE of design_1_SPI_Master_0_0_spi_master is
  signal SPI_STATUS_REG : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal assert_cs : STD_LOGIC;
  signal \^cs_n\ : STD_LOGIC;
  signal fall_en : STD_LOGIC;
  signal internal_rise_en : STD_LOGIC;
  signal l : STD_LOGIC;
  signal latch_rx : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rise_en : STD_LOGIC;
  signal spi_clk_div_inst_n_0 : STD_LOGIC;
  signal spi_clk_div_inst_n_1 : STD_LOGIC;
  signal spi_fsm_inst_n_5 : STD_LOGIC;
  signal spi_fsm_inst_n_6 : STD_LOGIC;
  signal spi_fsm_inst_n_7 : STD_LOGIC;
  signal spi_shift_reg_inst_n_18 : STD_LOGIC;
  signal spi_shift_reg_inst_n_19 : STD_LOGIC;
  signal spi_shift_reg_inst_n_20 : STD_LOGIC;
  signal spi_shift_reg_inst_n_21 : STD_LOGIC;
  signal spi_shift_reg_inst_n_22 : STD_LOGIC;
  signal spi_shift_reg_inst_n_23 : STD_LOGIC;
  signal spi_shift_reg_inst_n_24 : STD_LOGIC;
  signal spi_shift_reg_inst_n_25 : STD_LOGIC;
  signal spi_shift_reg_inst_n_26 : STD_LOGIC;
  signal spi_shift_reg_inst_n_27 : STD_LOGIC;
  signal spi_shift_reg_inst_n_28 : STD_LOGIC;
  signal spi_shift_reg_inst_n_29 : STD_LOGIC;
  signal spi_shift_reg_inst_n_30 : STD_LOGIC;
  signal spi_shift_reg_inst_n_31 : STD_LOGIC;
  signal spi_shift_reg_inst_n_32 : STD_LOGIC;
begin
  cs_n <= \^cs_n\;
spi_clk_div_inst: entity work.design_1_SPI_Master_0_0_spi_clk_div
     port map (
      CO(0) => spi_clk_div_inst_n_0,
      Q(7 downto 0) => Q(7 downto 0),
      SPI_STATUS_REG(0) => SPI_STATUS_REG(0),
      SR(0) => spi_fsm_inst_n_5,
      fall_en => fall_en,
      internal_fall_en_reg_0 => spi_clk_div_inst_n_1,
      internal_rise_en => internal_rise_en,
      internal_rise_en_reg_0 => \transmit_shift_register_reg[15]\,
      rise_en => rise_en,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn
    );
spi_cs_ctrl_inst: entity work.design_1_SPI_Master_0_0_spi_cs_ctrl
     port map (
      cs_n => \^cs_n\,
      cs_n_reg_0 => spi_fsm_inst_n_7,
      s00_axi_aclk => s00_axi_aclk
    );
spi_fsm_inst: entity work.design_1_SPI_Master_0_0_spi_fsm
     port map (
      CO(0) => spi_clk_div_inst_n_0,
      D(15 downto 0) => p_1_in(15 downto 0),
      E(0) => latch_rx,
      Q(14) => spi_shift_reg_inst_n_18,
      Q(13) => spi_shift_reg_inst_n_19,
      Q(12) => spi_shift_reg_inst_n_20,
      Q(11) => spi_shift_reg_inst_n_21,
      Q(10) => spi_shift_reg_inst_n_22,
      Q(9) => spi_shift_reg_inst_n_23,
      Q(8) => spi_shift_reg_inst_n_24,
      Q(7) => spi_shift_reg_inst_n_25,
      Q(6) => spi_shift_reg_inst_n_26,
      Q(5) => spi_shift_reg_inst_n_27,
      Q(4) => spi_shift_reg_inst_n_28,
      Q(3) => spi_shift_reg_inst_n_29,
      Q(2) => spi_shift_reg_inst_n_30,
      Q(1) => spi_shift_reg_inst_n_31,
      Q(0) => spi_shift_reg_inst_n_32,
      SPI_STATUS_REG(1 downto 0) => SPI_STATUS_REG(1 downto 0),
      SR(0) => l,
      assert_cs => assert_cs,
      clk_div_en_reg_0(0) => spi_fsm_inst_n_5,
      cs_n => \^cs_n\,
      cs_n_reg => \transmit_shift_register_reg[15]\,
      fall_en => fall_en,
      internal_rise_en => internal_rise_en,
      load_reg_0(0) => spi_fsm_inst_n_6,
      load_reg_1 => spi_fsm_inst_n_7,
      load_reg_2 => \axi_rdata_reg[1]\,
      rise_en => rise_en,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sclk => sclk,
      start => start,
      \transmit_shift_register_reg[15]\ => spi_clk_div_inst_n_1,
      \transmit_shift_register_reg[15]_0\(15 downto 0) => \axi_rdata_reg[15]\(15 downto 0)
    );
spi_shift_reg_inst: entity work.design_1_SPI_Master_0_0_spi_shift_reg
     port map (
      D(15 downto 0) => D(15 downto 0),
      E(0) => spi_fsm_inst_n_6,
      Q(7 downto 0) => Q(7 downto 0),
      SPI_STATUS_REG(1 downto 0) => SPI_STATUS_REG(1 downto 0),
      SR(0) => l,
      assert_cs => assert_cs,
      \axi_rdata_reg[15]\(15 downto 0) => \axi_rdata_reg[15]\(15 downto 0),
      \axi_rdata_reg[1]\ => \axi_rdata_reg[1]\,
      miso => miso,
      mosi => mosi,
      mosi_reg_0 => spi_clk_div_inst_n_1,
      \receive_shift_register_reg[15]_0\(0) => rise_en,
      \rx_data_reg[15]_0\(0) => latch_rx,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sel0(2 downto 0) => sel0(2 downto 0),
      \transmit_shift_register_reg[14]_0\(14) => spi_shift_reg_inst_n_18,
      \transmit_shift_register_reg[14]_0\(13) => spi_shift_reg_inst_n_19,
      \transmit_shift_register_reg[14]_0\(12) => spi_shift_reg_inst_n_20,
      \transmit_shift_register_reg[14]_0\(11) => spi_shift_reg_inst_n_21,
      \transmit_shift_register_reg[14]_0\(10) => spi_shift_reg_inst_n_22,
      \transmit_shift_register_reg[14]_0\(9) => spi_shift_reg_inst_n_23,
      \transmit_shift_register_reg[14]_0\(8) => spi_shift_reg_inst_n_24,
      \transmit_shift_register_reg[14]_0\(7) => spi_shift_reg_inst_n_25,
      \transmit_shift_register_reg[14]_0\(6) => spi_shift_reg_inst_n_26,
      \transmit_shift_register_reg[14]_0\(5) => spi_shift_reg_inst_n_27,
      \transmit_shift_register_reg[14]_0\(4) => spi_shift_reg_inst_n_28,
      \transmit_shift_register_reg[14]_0\(3) => spi_shift_reg_inst_n_29,
      \transmit_shift_register_reg[14]_0\(2) => spi_shift_reg_inst_n_30,
      \transmit_shift_register_reg[14]_0\(1) => spi_shift_reg_inst_n_31,
      \transmit_shift_register_reg[14]_0\(0) => spi_shift_reg_inst_n_32,
      \transmit_shift_register_reg[15]_0\ => \transmit_shift_register_reg[15]\,
      \transmit_shift_register_reg[15]_1\(15 downto 0) => p_1_in(15 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_SPI_Master_0_0_SPI_Master_v1_0_S00_AXI is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    cs_n : out STD_LOGIC;
    s00_axi_rvalid : out STD_LOGIC;
    mosi : out STD_LOGIC;
    sclk : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    miso : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_SPI_Master_0_0_SPI_Master_v1_0_S00_AXI : entity is "SPI_Master_v1_0_S00_AXI";
end design_1_SPI_Master_0_0_SPI_Master_v1_0_S00_AXI;

architecture STRUCTURE of design_1_SPI_Master_0_0_SPI_Master_v1_0_S00_AXI is
  signal SPI_CLK_DIV_REG : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \SPI_CLK_DIV_REG[7]_i_1_n_0\ : STD_LOGIC;
  signal \SPI_CTRL_REG[1]_i_1_n_0\ : STD_LOGIC;
  signal \SPI_CTRL_REG[1]_i_2_n_0\ : STD_LOGIC;
  signal \SPI_CTRL_REG_reg_n_0_[1]\ : STD_LOGIC;
  signal SPI_TX_REG : STD_LOGIC_VECTOR ( 15 downto 7 );
  signal \SPI_TX_REG_reg_n_0_[0]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[10]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[11]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[12]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[13]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[14]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[15]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[1]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[2]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[3]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[4]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[5]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[6]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[7]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[8]\ : STD_LOGIC;
  signal \SPI_TX_REG_reg_n_0_[9]\ : STD_LOGIC;
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_awready_i_1_n_0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \axi_rdata[30]_i_2_n_0\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal p_0_in_0 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal reg_data_out : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal \^s00_axi_rvalid\ : STD_LOGIC;
  signal sel0 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal slv_reg_rden : STD_LOGIC;
  signal \slv_reg_wren__2\ : STD_LOGIC;
  signal start : STD_LOGIC;
  signal start_i_1_n_0 : STD_LOGIC;
  signal start_i_2_n_0 : STD_LOGIC;
  signal temp_spi_rst_reg_i_1_n_0 : STD_LOGIC;
  signal temp_spi_rst_reg_i_2_n_0 : STD_LOGIC;
  signal temp_spi_rst_reg_reg_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of start_i_2 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of temp_spi_rst_reg_i_2 : label is "soft_lutpair16";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
  s00_axi_rvalid <= \^s00_axi_rvalid\;
\SPI_CLK_DIV_REG[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in_0(0),
      I2 => p_0_in_0(1),
      I3 => s00_axi_wstrb(0),
      I4 => p_0_in_0(2),
      O => \SPI_CLK_DIV_REG[7]_i_1_n_0\
    );
\SPI_CLK_DIV_REG[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => \^s_axi_awready\,
      I2 => \^s_axi_wready\,
      I3 => s00_axi_awvalid,
      O => \slv_reg_wren__2\
    );
\SPI_CLK_DIV_REG_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \SPI_CLK_DIV_REG[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => SPI_CLK_DIV_REG(0),
      R => axi_awready_i_1_n_0
    );
\SPI_CLK_DIV_REG_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \SPI_CLK_DIV_REG[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => SPI_CLK_DIV_REG(1),
      R => axi_awready_i_1_n_0
    );
\SPI_CLK_DIV_REG_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \SPI_CLK_DIV_REG[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => SPI_CLK_DIV_REG(2),
      R => axi_awready_i_1_n_0
    );
\SPI_CLK_DIV_REG_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \SPI_CLK_DIV_REG[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => SPI_CLK_DIV_REG(3),
      R => axi_awready_i_1_n_0
    );
\SPI_CLK_DIV_REG_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \SPI_CLK_DIV_REG[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => SPI_CLK_DIV_REG(4),
      R => axi_awready_i_1_n_0
    );
\SPI_CLK_DIV_REG_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \SPI_CLK_DIV_REG[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => SPI_CLK_DIV_REG(5),
      R => axi_awready_i_1_n_0
    );
\SPI_CLK_DIV_REG_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \SPI_CLK_DIV_REG[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => SPI_CLK_DIV_REG(6),
      R => axi_awready_i_1_n_0
    );
\SPI_CLK_DIV_REG_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \SPI_CLK_DIV_REG[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => SPI_CLK_DIV_REG(7),
      R => axi_awready_i_1_n_0
    );
\SPI_CTRL_REG[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => s00_axi_wdata(1),
      I1 => s00_axi_wstrb(0),
      I2 => p_0_in_0(1),
      I3 => \SPI_CTRL_REG[1]_i_2_n_0\,
      I4 => \slv_reg_wren__2\,
      I5 => \SPI_CTRL_REG_reg_n_0_[1]\,
      O => \SPI_CTRL_REG[1]_i_1_n_0\
    );
\SPI_CTRL_REG[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => p_0_in_0(2),
      I1 => p_0_in_0(0),
      O => \SPI_CTRL_REG[1]_i_2_n_0\
    );
\SPI_CTRL_REG_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \SPI_CTRL_REG[1]_i_1_n_0\,
      Q => \SPI_CTRL_REG_reg_n_0_[1]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => s00_axi_wstrb(1),
      O => SPI_TX_REG(15)
    );
\SPI_TX_REG[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => s00_axi_wstrb(0),
      O => SPI_TX_REG(7)
    );
\SPI_TX_REG_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(7),
      D => s00_axi_wdata(0),
      Q => \SPI_TX_REG_reg_n_0_[0]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(15),
      D => s00_axi_wdata(10),
      Q => \SPI_TX_REG_reg_n_0_[10]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(15),
      D => s00_axi_wdata(11),
      Q => \SPI_TX_REG_reg_n_0_[11]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(15),
      D => s00_axi_wdata(12),
      Q => \SPI_TX_REG_reg_n_0_[12]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(15),
      D => s00_axi_wdata(13),
      Q => \SPI_TX_REG_reg_n_0_[13]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(15),
      D => s00_axi_wdata(14),
      Q => \SPI_TX_REG_reg_n_0_[14]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(15),
      D => s00_axi_wdata(15),
      Q => \SPI_TX_REG_reg_n_0_[15]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(7),
      D => s00_axi_wdata(1),
      Q => \SPI_TX_REG_reg_n_0_[1]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(7),
      D => s00_axi_wdata(2),
      Q => \SPI_TX_REG_reg_n_0_[2]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(7),
      D => s00_axi_wdata(3),
      Q => \SPI_TX_REG_reg_n_0_[3]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(7),
      D => s00_axi_wdata(4),
      Q => \SPI_TX_REG_reg_n_0_[4]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(7),
      D => s00_axi_wdata(5),
      Q => \SPI_TX_REG_reg_n_0_[5]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(7),
      D => s00_axi_wdata(6),
      Q => \SPI_TX_REG_reg_n_0_[6]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(7),
      D => s00_axi_wdata(7),
      Q => \SPI_TX_REG_reg_n_0_[7]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(15),
      D => s00_axi_wdata(8),
      Q => \SPI_TX_REG_reg_n_0_[8]\,
      R => axi_awready_i_1_n_0
    );
\SPI_TX_REG_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => SPI_TX_REG(15),
      D => s00_axi_wdata(9),
      Q => \SPI_TX_REG_reg_n_0_[9]\,
      R => axi_awready_i_1_n_0
    );
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFF8CCC8CCC8CCC"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => axi_awready_i_1_n_0
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => sel0(0),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => sel0(1),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(2),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => sel0(2),
      O => \axi_araddr[4]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => sel0(0),
      S => axi_awready_i_1_n_0
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => sel0(1),
      S => axi_awready_i_1_n_0
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[4]_i_1_n_0\,
      Q => sel0(2),
      S => axi_awready_i_1_n_0
    );
axi_arready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => axi_awready_i_1_n_0
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => aw_en_reg_n_0,
      I4 => \^s_axi_awready\,
      I5 => p_0_in_0(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => aw_en_reg_n_0,
      I4 => \^s_axi_awready\,
      I5 => p_0_in_0(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(2),
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => aw_en_reg_n_0,
      I4 => \^s_axi_awready\,
      I5 => p_0_in_0(2),
      O => \axi_awaddr[4]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in_0(0),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in_0(1),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[4]_i_1_n_0\,
      Q => p_0_in_0(2),
      R => axi_awready_i_1_n_0
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => axi_awready_i_1_n_0
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => aw_en_reg_n_0,
      I3 => \^s_axi_awready\,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => axi_awready_i_1_n_0
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => \^s_axi_awready\,
      I2 => \^s_axi_wready\,
      I3 => s00_axi_awvalid,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => axi_awready_i_1_n_0
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s00_axi_arvalid,
      I2 => \^s00_axi_rvalid\,
      O => slv_reg_rden
    );
\axi_rdata[30]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => sel0(0),
      I1 => sel0(1),
      I2 => sel0(2),
      O => \axi_rdata[30]_i_2_n_0\
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => \axi_rdata[30]_i_2_n_0\,
      Q => s00_axi_rdata(16),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => axi_awready_i_1_n_0
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08F8"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s_axi_arready\,
      I2 => \^s00_axi_rvalid\,
      I3 => s00_axi_rready,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^s00_axi_rvalid\,
      R => axi_awready_i_1_n_0
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => aw_en_reg_n_0,
      I3 => \^s_axi_wready\,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^s_axi_wready\,
      R => axi_awready_i_1_n_0
    );
spi_master_inst: entity work.design_1_SPI_Master_0_0_spi_master
     port map (
      D(15 downto 0) => reg_data_out(15 downto 0),
      Q(7 downto 0) => SPI_CLK_DIV_REG(7 downto 0),
      \axi_rdata_reg[15]\(15) => \SPI_TX_REG_reg_n_0_[15]\,
      \axi_rdata_reg[15]\(14) => \SPI_TX_REG_reg_n_0_[14]\,
      \axi_rdata_reg[15]\(13) => \SPI_TX_REG_reg_n_0_[13]\,
      \axi_rdata_reg[15]\(12) => \SPI_TX_REG_reg_n_0_[12]\,
      \axi_rdata_reg[15]\(11) => \SPI_TX_REG_reg_n_0_[11]\,
      \axi_rdata_reg[15]\(10) => \SPI_TX_REG_reg_n_0_[10]\,
      \axi_rdata_reg[15]\(9) => \SPI_TX_REG_reg_n_0_[9]\,
      \axi_rdata_reg[15]\(8) => \SPI_TX_REG_reg_n_0_[8]\,
      \axi_rdata_reg[15]\(7) => \SPI_TX_REG_reg_n_0_[7]\,
      \axi_rdata_reg[15]\(6) => \SPI_TX_REG_reg_n_0_[6]\,
      \axi_rdata_reg[15]\(5) => \SPI_TX_REG_reg_n_0_[5]\,
      \axi_rdata_reg[15]\(4) => \SPI_TX_REG_reg_n_0_[4]\,
      \axi_rdata_reg[15]\(3) => \SPI_TX_REG_reg_n_0_[3]\,
      \axi_rdata_reg[15]\(2) => \SPI_TX_REG_reg_n_0_[2]\,
      \axi_rdata_reg[15]\(1) => \SPI_TX_REG_reg_n_0_[1]\,
      \axi_rdata_reg[15]\(0) => \SPI_TX_REG_reg_n_0_[0]\,
      \axi_rdata_reg[1]\ => \SPI_CTRL_REG_reg_n_0_[1]\,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sclk => sclk,
      sel0(2 downto 0) => sel0(2 downto 0),
      start => start,
      \transmit_shift_register_reg[15]\ => temp_spi_rst_reg_reg_n_0
    );
start_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C0AA"
    )
        port map (
      I0 => start,
      I1 => start_i_2_n_0,
      I2 => \slv_reg_wren__2\,
      I3 => s00_axi_aresetn,
      O => start_i_1_n_0
    );
start_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => p_0_in_0(0),
      I1 => p_0_in_0(2),
      I2 => p_0_in_0(1),
      I3 => s00_axi_wdata(0),
      I4 => s00_axi_wstrb(0),
      O => start_i_2_n_0
    );
start_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => start_i_1_n_0,
      Q => start,
      R => '0'
    );
temp_spi_rst_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C0AA"
    )
        port map (
      I0 => temp_spi_rst_reg_reg_n_0,
      I1 => temp_spi_rst_reg_i_2_n_0,
      I2 => \slv_reg_wren__2\,
      I3 => s00_axi_aresetn,
      O => temp_spi_rst_reg_i_1_n_0
    );
temp_spi_rst_reg_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => p_0_in_0(1),
      I1 => p_0_in_0(2),
      I2 => p_0_in_0(0),
      I3 => s00_axi_wdata(0),
      I4 => s00_axi_wstrb(0),
      O => temp_spi_rst_reg_i_2_n_0
    );
temp_spi_rst_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => temp_spi_rst_reg_i_1_n_0,
      Q => temp_spi_rst_reg_reg_n_0,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_SPI_Master_0_0_SPI_Master_v1_0 is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    cs_n : out STD_LOGIC;
    s00_axi_rvalid : out STD_LOGIC;
    mosi : out STD_LOGIC;
    sclk : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    miso : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_SPI_Master_0_0_SPI_Master_v1_0 : entity is "SPI_Master_v1_0";
end design_1_SPI_Master_0_0_SPI_Master_v1_0;

architecture STRUCTURE of design_1_SPI_Master_0_0_SPI_Master_v1_0 is
begin
SPI_Master_v1_0_S00_AXI_inst: entity work.design_1_SPI_Master_0_0_SPI_Master_v1_0_S00_AXI
     port map (
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WREADY => S_AXI_WREADY,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(2 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(2 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(16 downto 0) => s00_axi_rdata(16 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_SPI_Master_0_0 is
  port (
    miso : in STD_LOGIC;
    cs_n : out STD_LOGIC;
    sclk : out STD_LOGIC;
    mosi : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_SPI_Master_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_SPI_Master_0_0 : entity is "design_1_SPI_Master_0_0,SPI_Master_v1_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_SPI_Master_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_SPI_Master_0_0 : entity is "SPI_Master_v1_0,Vivado 2023.2";
end design_1_SPI_Master_0_0;

architecture STRUCTURE of design_1_SPI_Master_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^s00_axi_rdata\ : STD_LOGIC_VECTOR ( 28 downto 0 );
  attribute x_interface_info : string;
  attribute x_interface_info of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute x_interface_parameter of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute x_interface_info of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute x_interface_info of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute x_interface_info of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute x_interface_info of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute x_interface_info of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute x_interface_info of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute x_interface_info of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute x_interface_info of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute x_interface_info of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute x_interface_info of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute x_interface_info of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute x_interface_info of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute x_interface_parameter of s00_axi_awaddr : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 7, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute x_interface_info of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute x_interface_info of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute x_interface_info of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute x_interface_info of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute x_interface_info of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rdata(31) <= \<const0>\;
  s00_axi_rdata(30) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(29) <= \<const0>\;
  s00_axi_rdata(28) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(27) <= \<const0>\;
  s00_axi_rdata(26) <= \<const0>\;
  s00_axi_rdata(25) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(24) <= \<const0>\;
  s00_axi_rdata(23) <= \<const0>\;
  s00_axi_rdata(22) <= \<const0>\;
  s00_axi_rdata(21) <= \<const0>\;
  s00_axi_rdata(20) <= \<const0>\;
  s00_axi_rdata(19) <= \<const0>\;
  s00_axi_rdata(18) <= \<const0>\;
  s00_axi_rdata(17) <= \<const0>\;
  s00_axi_rdata(16) <= \<const0>\;
  s00_axi_rdata(15 downto 0) <= \^s00_axi_rdata\(15 downto 0);
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_SPI_Master_0_0_SPI_Master_v1_0
     port map (
      S_AXI_ARREADY => s00_axi_arready,
      S_AXI_AWREADY => s00_axi_awready,
      S_AXI_WREADY => s00_axi_wready,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(4 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(4 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(16) => \^s00_axi_rdata\(28),
      s00_axi_rdata(15 downto 0) => \^s00_axi_rdata\(15 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk
    );
end STRUCTURE;
