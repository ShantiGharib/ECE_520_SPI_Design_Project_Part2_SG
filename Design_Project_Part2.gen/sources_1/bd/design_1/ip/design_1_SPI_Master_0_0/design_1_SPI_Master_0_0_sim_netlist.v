// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (win64) Build 4029153 Fri Oct 13 20:14:34 MDT 2023
// Date        : Wed Dec 16 14:22:27 2026
// Host        : Shanti_PC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Shanti/Desktop/Design_Project_Part2/Design_Project_Part2.gen/sources_1/bd/design_1/ip/design_1_SPI_Master_0_0/design_1_SPI_Master_0_0_sim_netlist.v
// Design      : design_1_SPI_Master_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_SPI_Master_0_0,SPI_Master_v1_0,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "SPI_Master_v1_0,Vivado 2023.2" *) 
(* NotValidForBitStream *)
module design_1_SPI_Master_0_0
   (miso,
    cs_n,
    sclk,
    mosi,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  input miso;
  output cs_n;
  output sclk;
  output mosi;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 7, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [4:0]s00_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [4:0]s00_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input s00_axi_rready;

  wire \<const0> ;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [4:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [4:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [28:0]\^s00_axi_rdata ;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rdata[31] = \<const0> ;
  assign s00_axi_rdata[30] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[29] = \<const0> ;
  assign s00_axi_rdata[28] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[27] = \<const0> ;
  assign s00_axi_rdata[26] = \<const0> ;
  assign s00_axi_rdata[25] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[24] = \<const0> ;
  assign s00_axi_rdata[23] = \<const0> ;
  assign s00_axi_rdata[22] = \<const0> ;
  assign s00_axi_rdata[21] = \<const0> ;
  assign s00_axi_rdata[20] = \<const0> ;
  assign s00_axi_rdata[19] = \<const0> ;
  assign s00_axi_rdata[18] = \<const0> ;
  assign s00_axi_rdata[17] = \<const0> ;
  assign s00_axi_rdata[16] = \<const0> ;
  assign s00_axi_rdata[15:0] = \^s00_axi_rdata [15:0];
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_SPI_Master_0_0_SPI_Master_v1_0 U0
       (.S_AXI_ARREADY(s00_axi_arready),
        .S_AXI_AWREADY(s00_axi_awready),
        .S_AXI_WREADY(s00_axi_wready),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[4:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[4:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata({\^s00_axi_rdata [28],\^s00_axi_rdata [15:0]}),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata[15:0]),
        .s00_axi_wstrb(s00_axi_wstrb[1:0]),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "SPI_Master_v1_0" *) 
module design_1_SPI_Master_0_0_SPI_Master_v1_0
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    cs_n,
    s00_axi_rvalid,
    mosi,
    sclk,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_wdata,
    miso,
    s00_axi_araddr,
    s00_axi_arvalid,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output [16:0]s00_axi_rdata;
  output cs_n;
  output s00_axi_rvalid;
  output mosi;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_aclk;
  input [2:0]s00_axi_awaddr;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input [15:0]s00_axi_wdata;
  input miso;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input [1:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  design_1_SPI_Master_0_0_SPI_Master_v1_0_S00_AXI SPI_Master_v1_0_S00_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "SPI_Master_v1_0_S00_AXI" *) 
module design_1_SPI_Master_0_0_SPI_Master_v1_0_S00_AXI
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    cs_n,
    s00_axi_rvalid,
    mosi,
    sclk,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_wdata,
    miso,
    s00_axi_araddr,
    s00_axi_arvalid,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output [16:0]s00_axi_rdata;
  output cs_n;
  output s00_axi_rvalid;
  output mosi;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_aclk;
  input [2:0]s00_axi_awaddr;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input [15:0]s00_axi_wdata;
  input miso;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input [1:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire [7:0]SPI_CLK_DIV_REG;
  wire \SPI_CLK_DIV_REG[7]_i_1_n_0 ;
  wire \SPI_CTRL_REG[1]_i_1_n_0 ;
  wire \SPI_CTRL_REG[1]_i_2_n_0 ;
  wire \SPI_CTRL_REG_reg_n_0_[1] ;
  wire [15:7]SPI_TX_REG;
  wire \SPI_TX_REG_reg_n_0_[0] ;
  wire \SPI_TX_REG_reg_n_0_[10] ;
  wire \SPI_TX_REG_reg_n_0_[11] ;
  wire \SPI_TX_REG_reg_n_0_[12] ;
  wire \SPI_TX_REG_reg_n_0_[13] ;
  wire \SPI_TX_REG_reg_n_0_[14] ;
  wire \SPI_TX_REG_reg_n_0_[15] ;
  wire \SPI_TX_REG_reg_n_0_[1] ;
  wire \SPI_TX_REG_reg_n_0_[2] ;
  wire \SPI_TX_REG_reg_n_0_[3] ;
  wire \SPI_TX_REG_reg_n_0_[4] ;
  wire \SPI_TX_REG_reg_n_0_[5] ;
  wire \SPI_TX_REG_reg_n_0_[6] ;
  wire \SPI_TX_REG_reg_n_0_[7] ;
  wire \SPI_TX_REG_reg_n_0_[8] ;
  wire \SPI_TX_REG_reg_n_0_[9] ;
  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire axi_arready0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire \axi_awaddr[4]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_awready_i_1_n_0;
  wire axi_bvalid_i_1_n_0;
  wire \axi_rdata[30]_i_2_n_0 ;
  wire axi_rvalid_i_1_n_0;
  wire axi_wready0;
  wire cs_n;
  wire miso;
  wire mosi;
  wire [2:0]p_0_in_0;
  wire [15:0]reg_data_out;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;
  wire [2:0]sel0;
  wire slv_reg_rden;
  wire slv_reg_wren__2;
  wire start;
  wire start_i_1_n_0;
  wire start_i_2_n_0;
  wire temp_spi_rst_reg_i_1_n_0;
  wire temp_spi_rst_reg_i_2_n_0;
  wire temp_spi_rst_reg_reg_n_0;

  LUT5 #(
    .INIT(32'h20000000)) 
    \SPI_CLK_DIV_REG[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in_0[0]),
        .I2(p_0_in_0[1]),
        .I3(s00_axi_wstrb[0]),
        .I4(p_0_in_0[2]),
        .O(\SPI_CLK_DIV_REG[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \SPI_CLK_DIV_REG[7]_i_2 
       (.I0(s00_axi_wvalid),
        .I1(S_AXI_AWREADY),
        .I2(S_AXI_WREADY),
        .I3(s00_axi_awvalid),
        .O(slv_reg_wren__2));
  FDRE \SPI_CLK_DIV_REG_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\SPI_CLK_DIV_REG[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(SPI_CLK_DIV_REG[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_CLK_DIV_REG_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\SPI_CLK_DIV_REG[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(SPI_CLK_DIV_REG[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_CLK_DIV_REG_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\SPI_CLK_DIV_REG[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(SPI_CLK_DIV_REG[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_CLK_DIV_REG_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\SPI_CLK_DIV_REG[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(SPI_CLK_DIV_REG[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_CLK_DIV_REG_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\SPI_CLK_DIV_REG[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(SPI_CLK_DIV_REG[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_CLK_DIV_REG_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\SPI_CLK_DIV_REG[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(SPI_CLK_DIV_REG[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_CLK_DIV_REG_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\SPI_CLK_DIV_REG[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(SPI_CLK_DIV_REG[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_CLK_DIV_REG_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\SPI_CLK_DIV_REG[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(SPI_CLK_DIV_REG[7]),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \SPI_CTRL_REG[1]_i_1 
       (.I0(s00_axi_wdata[1]),
        .I1(s00_axi_wstrb[0]),
        .I2(p_0_in_0[1]),
        .I3(\SPI_CTRL_REG[1]_i_2_n_0 ),
        .I4(slv_reg_wren__2),
        .I5(\SPI_CTRL_REG_reg_n_0_[1] ),
        .O(\SPI_CTRL_REG[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \SPI_CTRL_REG[1]_i_2 
       (.I0(p_0_in_0[2]),
        .I1(p_0_in_0[0]),
        .O(\SPI_CTRL_REG[1]_i_2_n_0 ));
  FDRE \SPI_CTRL_REG_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\SPI_CTRL_REG[1]_i_1_n_0 ),
        .Q(\SPI_CTRL_REG_reg_n_0_[1] ),
        .R(axi_awready_i_1_n_0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \SPI_TX_REG[15]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(s00_axi_wstrb[1]),
        .O(SPI_TX_REG[15]));
  LUT5 #(
    .INIT(32'h02000000)) 
    \SPI_TX_REG[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(s00_axi_wstrb[0]),
        .O(SPI_TX_REG[7]));
  FDRE \SPI_TX_REG_reg[0] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[7]),
        .D(s00_axi_wdata[0]),
        .Q(\SPI_TX_REG_reg_n_0_[0] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[10] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[15]),
        .D(s00_axi_wdata[10]),
        .Q(\SPI_TX_REG_reg_n_0_[10] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[11] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[15]),
        .D(s00_axi_wdata[11]),
        .Q(\SPI_TX_REG_reg_n_0_[11] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[12] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[15]),
        .D(s00_axi_wdata[12]),
        .Q(\SPI_TX_REG_reg_n_0_[12] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[13] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[15]),
        .D(s00_axi_wdata[13]),
        .Q(\SPI_TX_REG_reg_n_0_[13] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[14] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[15]),
        .D(s00_axi_wdata[14]),
        .Q(\SPI_TX_REG_reg_n_0_[14] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[15] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[15]),
        .D(s00_axi_wdata[15]),
        .Q(\SPI_TX_REG_reg_n_0_[15] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[1] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[7]),
        .D(s00_axi_wdata[1]),
        .Q(\SPI_TX_REG_reg_n_0_[1] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[2] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[7]),
        .D(s00_axi_wdata[2]),
        .Q(\SPI_TX_REG_reg_n_0_[2] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[3] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[7]),
        .D(s00_axi_wdata[3]),
        .Q(\SPI_TX_REG_reg_n_0_[3] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[4] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[7]),
        .D(s00_axi_wdata[4]),
        .Q(\SPI_TX_REG_reg_n_0_[4] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[5] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[7]),
        .D(s00_axi_wdata[5]),
        .Q(\SPI_TX_REG_reg_n_0_[5] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[6] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[7]),
        .D(s00_axi_wdata[6]),
        .Q(\SPI_TX_REG_reg_n_0_[6] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[7] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[7]),
        .D(s00_axi_wdata[7]),
        .Q(\SPI_TX_REG_reg_n_0_[7] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[8] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[15]),
        .D(s00_axi_wdata[8]),
        .Q(\SPI_TX_REG_reg_n_0_[8] ),
        .R(axi_awready_i_1_n_0));
  FDRE \SPI_TX_REG_reg[9] 
       (.C(s00_axi_aclk),
        .CE(SPI_TX_REG[15]),
        .D(s00_axi_wdata[9]),
        .Q(\SPI_TX_REG_reg_n_0_[9] ),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'hBFFF8CCC8CCC8CCC)) 
    aw_en_i_1
       (.I0(S_AXI_AWREADY),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(sel0[0]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(sel0[1]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[4]_i_1 
       (.I0(s00_axi_araddr[2]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(sel0[2]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  FDSE \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(sel0[0]),
        .S(axi_awready_i_1_n_0));
  FDSE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(sel0[1]),
        .S(axi_awready_i_1_n_0));
  FDSE \axi_araddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(sel0[2]),
        .S(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(aw_en_reg_n_0),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in_0[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(aw_en_reg_n_0),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in_0[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[4]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(aw_en_reg_n_0),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in_0[2]),
        .O(\axi_awaddr[4]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in_0[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in_0[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[4]_i_1_n_0 ),
        .Q(p_0_in_0[2]),
        .R(axi_awready_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    axi_awready_i_2
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(aw_en_reg_n_0),
        .I3(S_AXI_AWREADY),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    axi_bvalid_i_1
       (.I0(s00_axi_wvalid),
        .I1(S_AXI_AWREADY),
        .I2(S_AXI_WREADY),
        .I3(s00_axi_awvalid),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(axi_awready_i_1_n_0));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_rdata[30]_i_1 
       (.I0(S_AXI_ARREADY),
        .I1(s00_axi_arvalid),
        .I2(s00_axi_rvalid),
        .O(slv_reg_rden));
  LUT3 #(
    .INIT(8'h01)) 
    \axi_rdata[30]_i_2 
       (.I0(sel0[0]),
        .I1(sel0[1]),
        .I2(sel0[2]),
        .O(\axi_rdata[30]_i_2_n_0 ));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(\axi_rdata[30]_i_2_n_0 ),
        .Q(s00_axi_rdata[16]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h08F8)) 
    axi_rvalid_i_1
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .I2(s00_axi_rvalid),
        .I3(s00_axi_rready),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(s00_axi_rvalid),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    axi_wready_i_1
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(aw_en_reg_n_0),
        .I3(S_AXI_WREADY),
        .O(axi_wready0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(axi_awready_i_1_n_0));
  design_1_SPI_Master_0_0_spi_master spi_master_inst
       (.D(reg_data_out),
        .Q(SPI_CLK_DIV_REG),
        .\axi_rdata_reg[15] ({\SPI_TX_REG_reg_n_0_[15] ,\SPI_TX_REG_reg_n_0_[14] ,\SPI_TX_REG_reg_n_0_[13] ,\SPI_TX_REG_reg_n_0_[12] ,\SPI_TX_REG_reg_n_0_[11] ,\SPI_TX_REG_reg_n_0_[10] ,\SPI_TX_REG_reg_n_0_[9] ,\SPI_TX_REG_reg_n_0_[8] ,\SPI_TX_REG_reg_n_0_[7] ,\SPI_TX_REG_reg_n_0_[6] ,\SPI_TX_REG_reg_n_0_[5] ,\SPI_TX_REG_reg_n_0_[4] ,\SPI_TX_REG_reg_n_0_[3] ,\SPI_TX_REG_reg_n_0_[2] ,\SPI_TX_REG_reg_n_0_[1] ,\SPI_TX_REG_reg_n_0_[0] }),
        .\axi_rdata_reg[1] (\SPI_CTRL_REG_reg_n_0_[1] ),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .sel0(sel0),
        .start(start),
        .\transmit_shift_register_reg[15] (temp_spi_rst_reg_reg_n_0));
  LUT4 #(
    .INIT(16'hC0AA)) 
    start_i_1
       (.I0(start),
        .I1(start_i_2_n_0),
        .I2(slv_reg_wren__2),
        .I3(s00_axi_aresetn),
        .O(start_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h10000000)) 
    start_i_2
       (.I0(p_0_in_0[0]),
        .I1(p_0_in_0[2]),
        .I2(p_0_in_0[1]),
        .I3(s00_axi_wdata[0]),
        .I4(s00_axi_wstrb[0]),
        .O(start_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    start_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(start_i_1_n_0),
        .Q(start),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hC0AA)) 
    temp_spi_rst_reg_i_1
       (.I0(temp_spi_rst_reg_reg_n_0),
        .I1(temp_spi_rst_reg_i_2_n_0),
        .I2(slv_reg_wren__2),
        .I3(s00_axi_aresetn),
        .O(temp_spi_rst_reg_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h10000000)) 
    temp_spi_rst_reg_i_2
       (.I0(p_0_in_0[1]),
        .I1(p_0_in_0[2]),
        .I2(p_0_in_0[0]),
        .I3(s00_axi_wdata[0]),
        .I4(s00_axi_wstrb[0]),
        .O(temp_spi_rst_reg_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    temp_spi_rst_reg_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(temp_spi_rst_reg_i_1_n_0),
        .Q(temp_spi_rst_reg_reg_n_0),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_clk_div" *) 
module design_1_SPI_Master_0_0_spi_clk_div
   (CO,
    internal_fall_en_reg_0,
    internal_rise_en,
    fall_en,
    rise_en,
    s00_axi_aclk,
    internal_rise_en_reg_0,
    s00_axi_aresetn,
    SPI_STATUS_REG,
    Q,
    SR);
  output [0:0]CO;
  output internal_fall_en_reg_0;
  output internal_rise_en;
  output fall_en;
  output rise_en;
  input s00_axi_aclk;
  input internal_rise_en_reg_0;
  input s00_axi_aresetn;
  input [0:0]SPI_STATUS_REG;
  input [7:0]Q;
  input [0:0]SR;

  wire [0:0]CO;
  wire [7:0]Q;
  wire [0:0]SPI_STATUS_REG;
  wire [0:0]SR;
  wire fall_en;
  wire internal_fall_en1_carry_i_1_n_0;
  wire internal_fall_en1_carry_i_2_n_0;
  wire internal_fall_en1_carry_i_3_n_0;
  wire internal_fall_en1_carry_i_4_n_0;
  wire internal_fall_en1_carry_i_5_n_0;
  wire internal_fall_en1_carry_i_6_n_0;
  wire internal_fall_en1_carry_i_7_n_0;
  wire internal_fall_en1_carry_i_8_n_0;
  wire internal_fall_en1_carry_n_1;
  wire internal_fall_en1_carry_n_2;
  wire internal_fall_en1_carry_n_3;
  wire internal_fall_en_i_1_n_0;
  wire internal_fall_en_reg_0;
  wire internal_rise_en;
  wire internal_rise_en_i_1_n_0;
  wire internal_rise_en_reg_0;
  wire phase_bit;
  wire phase_bit_i_1_n_0;
  wire [7:1]plusOp;
  wire rise_en;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire \spi_counter[0]_i_1_n_0 ;
  wire \spi_counter[7]_i_3_n_0 ;
  wire [7:0]spi_counter_reg;
  wire [3:0]NLW_internal_fall_en1_carry_O_UNCONNECTED;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 internal_fall_en1_carry
       (.CI(1'b0),
        .CO({CO,internal_fall_en1_carry_n_1,internal_fall_en1_carry_n_2,internal_fall_en1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({internal_fall_en1_carry_i_1_n_0,internal_fall_en1_carry_i_2_n_0,internal_fall_en1_carry_i_3_n_0,internal_fall_en1_carry_i_4_n_0}),
        .O(NLW_internal_fall_en1_carry_O_UNCONNECTED[3:0]),
        .S({internal_fall_en1_carry_i_5_n_0,internal_fall_en1_carry_i_6_n_0,internal_fall_en1_carry_i_7_n_0,internal_fall_en1_carry_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    internal_fall_en1_carry_i_1
       (.I0(Q[6]),
        .I1(spi_counter_reg[6]),
        .I2(spi_counter_reg[7]),
        .I3(Q[7]),
        .O(internal_fall_en1_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    internal_fall_en1_carry_i_2
       (.I0(Q[4]),
        .I1(spi_counter_reg[4]),
        .I2(spi_counter_reg[5]),
        .I3(Q[5]),
        .O(internal_fall_en1_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    internal_fall_en1_carry_i_3
       (.I0(Q[2]),
        .I1(spi_counter_reg[2]),
        .I2(spi_counter_reg[3]),
        .I3(Q[3]),
        .O(internal_fall_en1_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    internal_fall_en1_carry_i_4
       (.I0(Q[0]),
        .I1(spi_counter_reg[0]),
        .I2(spi_counter_reg[1]),
        .I3(Q[1]),
        .O(internal_fall_en1_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    internal_fall_en1_carry_i_5
       (.I0(Q[6]),
        .I1(spi_counter_reg[6]),
        .I2(Q[7]),
        .I3(spi_counter_reg[7]),
        .O(internal_fall_en1_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    internal_fall_en1_carry_i_6
       (.I0(Q[4]),
        .I1(spi_counter_reg[4]),
        .I2(Q[5]),
        .I3(spi_counter_reg[5]),
        .O(internal_fall_en1_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    internal_fall_en1_carry_i_7
       (.I0(Q[2]),
        .I1(spi_counter_reg[2]),
        .I2(Q[3]),
        .I3(spi_counter_reg[3]),
        .O(internal_fall_en1_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    internal_fall_en1_carry_i_8
       (.I0(Q[0]),
        .I1(spi_counter_reg[0]),
        .I2(Q[1]),
        .I3(spi_counter_reg[1]),
        .O(internal_fall_en1_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00001000)) 
    internal_fall_en_i_1
       (.I0(phase_bit),
        .I1(CO),
        .I2(SPI_STATUS_REG),
        .I3(s00_axi_aresetn),
        .I4(internal_rise_en_reg_0),
        .O(internal_fall_en_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    internal_fall_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(internal_fall_en_i_1_n_0),
        .Q(internal_fall_en_reg_0),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h02000000)) 
    internal_rise_en_i_1
       (.I0(phase_bit),
        .I1(CO),
        .I2(internal_rise_en_reg_0),
        .I3(s00_axi_aresetn),
        .I4(SPI_STATUS_REG),
        .O(internal_rise_en_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    internal_rise_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(internal_rise_en_i_1_n_0),
        .Q(internal_rise_en),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00009000)) 
    phase_bit_i_1
       (.I0(phase_bit),
        .I1(CO),
        .I2(SPI_STATUS_REG),
        .I3(s00_axi_aresetn),
        .I4(internal_rise_en_reg_0),
        .O(phase_bit_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    phase_bit_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(phase_bit_i_1_n_0),
        .Q(phase_bit),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \receive_shift_register[15]_i_1 
       (.I0(internal_rise_en),
        .I1(SPI_STATUS_REG),
        .O(rise_en));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sclk_i_3
       (.I0(internal_fall_en_reg_0),
        .I1(SPI_STATUS_REG),
        .O(fall_en));
  LUT1 #(
    .INIT(2'h1)) 
    \spi_counter[0]_i_1 
       (.I0(spi_counter_reg[0]),
        .O(\spi_counter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \spi_counter[1]_i_1 
       (.I0(spi_counter_reg[0]),
        .I1(spi_counter_reg[1]),
        .O(plusOp[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \spi_counter[2]_i_1 
       (.I0(spi_counter_reg[0]),
        .I1(spi_counter_reg[1]),
        .I2(spi_counter_reg[2]),
        .O(plusOp[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \spi_counter[3]_i_1 
       (.I0(spi_counter_reg[1]),
        .I1(spi_counter_reg[0]),
        .I2(spi_counter_reg[2]),
        .I3(spi_counter_reg[3]),
        .O(plusOp[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \spi_counter[4]_i_1 
       (.I0(spi_counter_reg[2]),
        .I1(spi_counter_reg[0]),
        .I2(spi_counter_reg[1]),
        .I3(spi_counter_reg[3]),
        .I4(spi_counter_reg[4]),
        .O(plusOp[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \spi_counter[5]_i_1 
       (.I0(spi_counter_reg[3]),
        .I1(spi_counter_reg[1]),
        .I2(spi_counter_reg[0]),
        .I3(spi_counter_reg[2]),
        .I4(spi_counter_reg[4]),
        .I5(spi_counter_reg[5]),
        .O(plusOp[5]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \spi_counter[6]_i_1 
       (.I0(\spi_counter[7]_i_3_n_0 ),
        .I1(spi_counter_reg[6]),
        .O(plusOp[6]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \spi_counter[7]_i_2 
       (.I0(\spi_counter[7]_i_3_n_0 ),
        .I1(spi_counter_reg[6]),
        .I2(spi_counter_reg[7]),
        .O(plusOp[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \spi_counter[7]_i_3 
       (.I0(spi_counter_reg[5]),
        .I1(spi_counter_reg[3]),
        .I2(spi_counter_reg[1]),
        .I3(spi_counter_reg[0]),
        .I4(spi_counter_reg[2]),
        .I5(spi_counter_reg[4]),
        .O(\spi_counter[7]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \spi_counter_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\spi_counter[0]_i_1_n_0 ),
        .Q(spi_counter_reg[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \spi_counter_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[1]),
        .Q(spi_counter_reg[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \spi_counter_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[2]),
        .Q(spi_counter_reg[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \spi_counter_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[3]),
        .Q(spi_counter_reg[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \spi_counter_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[4]),
        .Q(spi_counter_reg[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \spi_counter_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[5]),
        .Q(spi_counter_reg[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \spi_counter_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[6]),
        .Q(spi_counter_reg[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \spi_counter_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[7]),
        .Q(spi_counter_reg[7]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "spi_cs_ctrl" *) 
module design_1_SPI_Master_0_0_spi_cs_ctrl
   (cs_n,
    cs_n_reg_0,
    s00_axi_aclk);
  output cs_n;
  input cs_n_reg_0;
  input s00_axi_aclk;

  wire cs_n;
  wire cs_n_reg_0;
  wire s00_axi_aclk;

  FDRE #(
    .INIT(1'b1)) 
    cs_n_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(cs_n_reg_0),
        .Q(cs_n),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_fsm" *) 
module design_1_SPI_Master_0_0_spi_fsm
   (assert_cs,
    sclk,
    SPI_STATUS_REG,
    E,
    clk_div_en_reg_0,
    load_reg_0,
    load_reg_1,
    D,
    SR,
    s00_axi_aclk,
    s00_axi_aresetn,
    cs_n_reg,
    CO,
    \transmit_shift_register_reg[15] ,
    internal_rise_en,
    rise_en,
    cs_n,
    load_reg_2,
    start,
    \transmit_shift_register_reg[15]_0 ,
    Q,
    fall_en);
  output assert_cs;
  output sclk;
  output [1:0]SPI_STATUS_REG;
  output [0:0]E;
  output [0:0]clk_div_en_reg_0;
  output [0:0]load_reg_0;
  output load_reg_1;
  output [15:0]D;
  input [0:0]SR;
  input s00_axi_aclk;
  input s00_axi_aresetn;
  input cs_n_reg;
  input [0:0]CO;
  input \transmit_shift_register_reg[15] ;
  input internal_rise_en;
  input rise_en;
  input cs_n;
  input load_reg_2;
  input start;
  input [15:0]\transmit_shift_register_reg[15]_0 ;
  input [14:0]Q;
  input fall_en;

  wire [0:0]CO;
  wire [15:0]D;
  wire [0:0]E;
  wire \FSM_onehot_curr_state[0]_i_1_n_0 ;
  wire \FSM_onehot_curr_state[1]_i_1_n_0 ;
  wire \FSM_onehot_curr_state[2]_i_1_n_0 ;
  wire \FSM_onehot_curr_state[2]_i_2_n_0 ;
  wire \FSM_onehot_curr_state_reg_n_0_[0] ;
  wire \FSM_onehot_curr_state_reg_n_0_[1] ;
  wire \FSM_onehot_curr_state_reg_n_0_[2] ;
  wire [14:0]Q;
  wire [1:0]SPI_STATUS_REG;
  wire [0:0]SR;
  wire assert_cs;
  wire clk_div_en_i_1_n_0;
  wire clk_div_en_i_2_n_0;
  wire clk_div_en_i_3_n_0;
  wire [0:0]clk_div_en_reg_0;
  wire [3:0]counter;
  wire \counter[0]_i_1_n_0 ;
  wire \counter[3]_i_1_n_0 ;
  wire \counter[3]_i_3_n_0 ;
  wire [3:1]counter_0;
  wire cs_n;
  wire cs_n_reg;
  wire deassert_cs_i_1_n_0;
  wire fall_en;
  wire internal_rise_en;
  wire latch_rx_i_1_n_0;
  wire load_i_1_n_0;
  wire [0:0]load_reg_0;
  wire load_reg_1;
  wire load_reg_2;
  wire rise_en;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire sclk_i_2_n_0;
  wire start;
  wire \transmit_shift_register_reg[15] ;
  wire [15:0]\transmit_shift_register_reg[15]_0 ;

  LUT5 #(
    .INIT(32'hAAAAAEEE)) 
    \FSM_onehot_curr_state[0]_i_1 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .I1(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .I2(load_reg_2),
        .I3(start),
        .I4(\FSM_onehot_curr_state[2]_i_2_n_0 ),
        .O(\FSM_onehot_curr_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCCCCDDDDCCCCC888)) 
    \FSM_onehot_curr_state[1]_i_1 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .I1(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .I2(load_reg_2),
        .I3(start),
        .I4(\FSM_onehot_curr_state[2]_i_2_n_0 ),
        .I5(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .O(\FSM_onehot_curr_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAA8888888)) 
    \FSM_onehot_curr_state[2]_i_1 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .I2(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .I3(load_reg_2),
        .I4(start),
        .I5(\FSM_onehot_curr_state[2]_i_2_n_0 ),
        .O(\FSM_onehot_curr_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \FSM_onehot_curr_state[2]_i_2 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I1(counter[2]),
        .I2(counter[3]),
        .I3(counter[1]),
        .I4(counter[0]),
        .I5(rise_en),
        .O(\FSM_onehot_curr_state[2]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "idle_st:001,transfer_st:010,done_st:100," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_curr_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_curr_state[0]_i_1_n_0 ),
        .Q(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .S(SR));
  (* FSM_ENCODED_STATES = "idle_st:001,transfer_st:010,done_st:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_curr_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_curr_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .R(SR));
  (* FSM_ENCODED_STATES = "idle_st:001,transfer_st:010,done_st:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_curr_state_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_curr_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .R(SR));
  LUT5 #(
    .INIT(32'hEAFFEA00)) 
    clk_div_en_i_1
       (.I0(clk_div_en_i_2_n_0),
        .I1(\counter[3]_i_3_n_0 ),
        .I2(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I3(clk_div_en_i_3_n_0),
        .I4(SPI_STATUS_REG[0]),
        .O(clk_div_en_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h80)) 
    clk_div_en_i_2
       (.I0(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .I1(load_reg_2),
        .I2(start),
        .O(clk_div_en_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFAEAAAAAA)) 
    clk_div_en_i_3
       (.I0(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I2(\counter[3]_i_3_n_0 ),
        .I3(internal_rise_en),
        .I4(SPI_STATUS_REG[0]),
        .I5(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .O(clk_div_en_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    clk_div_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(clk_div_en_i_1_n_0),
        .Q(SPI_STATUS_REG[0]),
        .R(SR));
  LUT2 #(
    .INIT(4'h2)) 
    \counter[0]_i_1 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I1(counter[0]),
        .O(\counter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \counter[1]_i_1 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I1(counter[1]),
        .I2(counter[0]),
        .O(counter_0[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \counter[2]_i_1 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I1(counter[2]),
        .I2(counter[1]),
        .I3(counter[0]),
        .O(counter_0[2]));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \counter[3]_i_1 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .I1(SPI_STATUS_REG[0]),
        .I2(internal_rise_en),
        .I3(\counter[3]_i_3_n_0 ),
        .I4(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .O(\counter[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \counter[3]_i_2 
       (.I0(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I1(counter[3]),
        .I2(counter[2]),
        .I3(counter[0]),
        .I4(counter[1]),
        .O(counter_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \counter[3]_i_3 
       (.I0(counter[2]),
        .I1(counter[3]),
        .I2(counter[1]),
        .I3(counter[0]),
        .O(\counter[3]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\counter[3]_i_1_n_0 ),
        .D(\counter[0]_i_1_n_0 ),
        .Q(counter[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\counter[3]_i_1_n_0 ),
        .D(counter_0[1]),
        .Q(counter[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\counter[3]_i_1_n_0 ),
        .D(counter_0[2]),
        .Q(counter[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\counter[3]_i_1_n_0 ),
        .D(counter_0[3]),
        .Q(counter[3]),
        .R(SR));
  LUT5 #(
    .INIT(32'hFFFFFF4F)) 
    cs_n_i_1
       (.I0(assert_cs),
        .I1(cs_n),
        .I2(s00_axi_aresetn),
        .I3(cs_n_reg),
        .I4(SPI_STATUS_REG[1]),
        .O(load_reg_1));
  LUT6 #(
    .INIT(64'hCC00DD55CC008C00)) 
    deassert_cs_i_1
       (.I0(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I2(\counter[3]_i_3_n_0 ),
        .I3(rise_en),
        .I4(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .I5(SPI_STATUS_REG[1]),
        .O(deassert_cs_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    deassert_cs_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(deassert_cs_i_1_n_0),
        .Q(SPI_STATUS_REG[1]),
        .R(SR));
  LUT6 #(
    .INIT(64'hD5D5555580C00000)) 
    latch_rx_i_1
       (.I0(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .I1(SPI_STATUS_REG[0]),
        .I2(internal_rise_en),
        .I3(\counter[3]_i_3_n_0 ),
        .I4(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I5(E),
        .O(latch_rx_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    latch_rx_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(latch_rx_i_1_n_0),
        .Q(E),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hD555C000)) 
    load_i_1
       (.I0(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I1(start),
        .I2(load_reg_2),
        .I3(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .I4(assert_cs),
        .O(load_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    load_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(load_i_1_n_0),
        .Q(assert_cs),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFFFBFFFFFEEAA)) 
    sclk_i_2
       (.I0(\FSM_onehot_curr_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_curr_state_reg_n_0_[1] ),
        .I2(fall_en),
        .I3(rise_en),
        .I4(\FSM_onehot_curr_state_reg_n_0_[2] ),
        .I5(sclk),
        .O(sclk_i_2_n_0));
  FDSE #(
    .INIT(1'b1)) 
    sclk_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sclk_i_2_n_0),
        .Q(sclk),
        .S(SR));
  LUT4 #(
    .INIT(16'hF7FF)) 
    \spi_counter[7]_i_1 
       (.I0(SPI_STATUS_REG[0]),
        .I1(s00_axi_aresetn),
        .I2(cs_n_reg),
        .I3(CO),
        .O(clk_div_en_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \transmit_shift_register[0]_i_1 
       (.I0(assert_cs),
        .I1(\transmit_shift_register_reg[15]_0 [0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[10]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [10]),
        .I1(assert_cs),
        .I2(Q[9]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[11]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [11]),
        .I1(assert_cs),
        .I2(Q[10]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[12]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [12]),
        .I1(assert_cs),
        .I2(Q[11]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[13]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [13]),
        .I1(assert_cs),
        .I2(Q[12]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[14]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [14]),
        .I1(assert_cs),
        .I2(Q[13]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \transmit_shift_register[15]_i_1 
       (.I0(assert_cs),
        .I1(SPI_STATUS_REG[0]),
        .I2(\transmit_shift_register_reg[15] ),
        .O(load_reg_0));
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[15]_i_2 
       (.I0(\transmit_shift_register_reg[15]_0 [15]),
        .I1(assert_cs),
        .I2(Q[14]),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[1]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [1]),
        .I1(assert_cs),
        .I2(Q[0]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[2]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [2]),
        .I1(assert_cs),
        .I2(Q[1]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[3]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [3]),
        .I1(assert_cs),
        .I2(Q[2]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[4]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [4]),
        .I1(assert_cs),
        .I2(Q[3]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[5]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [5]),
        .I1(assert_cs),
        .I2(Q[4]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[6]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [6]),
        .I1(assert_cs),
        .I2(Q[5]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[7]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [7]),
        .I1(assert_cs),
        .I2(Q[6]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[8]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [8]),
        .I1(assert_cs),
        .I2(Q[7]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \transmit_shift_register[9]_i_1 
       (.I0(\transmit_shift_register_reg[15]_0 [9]),
        .I1(assert_cs),
        .I2(Q[8]),
        .O(D[9]));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module design_1_SPI_Master_0_0_spi_master
   (mosi,
    cs_n,
    sclk,
    D,
    s00_axi_aclk,
    s00_axi_aresetn,
    \transmit_shift_register_reg[15] ,
    \axi_rdata_reg[1] ,
    start,
    Q,
    \axi_rdata_reg[15] ,
    sel0,
    miso);
  output mosi;
  output cs_n;
  output sclk;
  output [15:0]D;
  input s00_axi_aclk;
  input s00_axi_aresetn;
  input \transmit_shift_register_reg[15] ;
  input \axi_rdata_reg[1] ;
  input start;
  input [7:0]Q;
  input [15:0]\axi_rdata_reg[15] ;
  input [2:0]sel0;
  input miso;

  wire [15:0]D;
  wire [7:0]Q;
  wire [1:0]SPI_STATUS_REG;
  wire assert_cs;
  wire [15:0]\axi_rdata_reg[15] ;
  wire \axi_rdata_reg[1] ;
  wire cs_n;
  wire fall_en;
  wire internal_rise_en;
  wire l;
  wire latch_rx;
  wire miso;
  wire mosi;
  wire [15:0]p_1_in;
  wire rise_en;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire [2:0]sel0;
  wire spi_clk_div_inst_n_0;
  wire spi_clk_div_inst_n_1;
  wire spi_fsm_inst_n_5;
  wire spi_fsm_inst_n_6;
  wire spi_fsm_inst_n_7;
  wire spi_shift_reg_inst_n_18;
  wire spi_shift_reg_inst_n_19;
  wire spi_shift_reg_inst_n_20;
  wire spi_shift_reg_inst_n_21;
  wire spi_shift_reg_inst_n_22;
  wire spi_shift_reg_inst_n_23;
  wire spi_shift_reg_inst_n_24;
  wire spi_shift_reg_inst_n_25;
  wire spi_shift_reg_inst_n_26;
  wire spi_shift_reg_inst_n_27;
  wire spi_shift_reg_inst_n_28;
  wire spi_shift_reg_inst_n_29;
  wire spi_shift_reg_inst_n_30;
  wire spi_shift_reg_inst_n_31;
  wire spi_shift_reg_inst_n_32;
  wire start;
  wire \transmit_shift_register_reg[15] ;

  design_1_SPI_Master_0_0_spi_clk_div spi_clk_div_inst
       (.CO(spi_clk_div_inst_n_0),
        .Q(Q),
        .SPI_STATUS_REG(SPI_STATUS_REG[0]),
        .SR(spi_fsm_inst_n_5),
        .fall_en(fall_en),
        .internal_fall_en_reg_0(spi_clk_div_inst_n_1),
        .internal_rise_en(internal_rise_en),
        .internal_rise_en_reg_0(\transmit_shift_register_reg[15] ),
        .rise_en(rise_en),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn));
  design_1_SPI_Master_0_0_spi_cs_ctrl spi_cs_ctrl_inst
       (.cs_n(cs_n),
        .cs_n_reg_0(spi_fsm_inst_n_7),
        .s00_axi_aclk(s00_axi_aclk));
  design_1_SPI_Master_0_0_spi_fsm spi_fsm_inst
       (.CO(spi_clk_div_inst_n_0),
        .D(p_1_in),
        .E(latch_rx),
        .Q({spi_shift_reg_inst_n_18,spi_shift_reg_inst_n_19,spi_shift_reg_inst_n_20,spi_shift_reg_inst_n_21,spi_shift_reg_inst_n_22,spi_shift_reg_inst_n_23,spi_shift_reg_inst_n_24,spi_shift_reg_inst_n_25,spi_shift_reg_inst_n_26,spi_shift_reg_inst_n_27,spi_shift_reg_inst_n_28,spi_shift_reg_inst_n_29,spi_shift_reg_inst_n_30,spi_shift_reg_inst_n_31,spi_shift_reg_inst_n_32}),
        .SPI_STATUS_REG(SPI_STATUS_REG),
        .SR(l),
        .assert_cs(assert_cs),
        .clk_div_en_reg_0(spi_fsm_inst_n_5),
        .cs_n(cs_n),
        .cs_n_reg(\transmit_shift_register_reg[15] ),
        .fall_en(fall_en),
        .internal_rise_en(internal_rise_en),
        .load_reg_0(spi_fsm_inst_n_6),
        .load_reg_1(spi_fsm_inst_n_7),
        .load_reg_2(\axi_rdata_reg[1] ),
        .rise_en(rise_en),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .start(start),
        .\transmit_shift_register_reg[15] (spi_clk_div_inst_n_1),
        .\transmit_shift_register_reg[15]_0 (\axi_rdata_reg[15] ));
  design_1_SPI_Master_0_0_spi_shift_reg spi_shift_reg_inst
       (.D(D),
        .E(spi_fsm_inst_n_6),
        .Q(Q),
        .SPI_STATUS_REG(SPI_STATUS_REG),
        .SR(l),
        .assert_cs(assert_cs),
        .\axi_rdata_reg[15] (\axi_rdata_reg[15] ),
        .\axi_rdata_reg[1] (\axi_rdata_reg[1] ),
        .miso(miso),
        .mosi(mosi),
        .mosi_reg_0(spi_clk_div_inst_n_1),
        .\receive_shift_register_reg[15]_0 (rise_en),
        .\rx_data_reg[15]_0 (latch_rx),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sel0(sel0),
        .\transmit_shift_register_reg[14]_0 ({spi_shift_reg_inst_n_18,spi_shift_reg_inst_n_19,spi_shift_reg_inst_n_20,spi_shift_reg_inst_n_21,spi_shift_reg_inst_n_22,spi_shift_reg_inst_n_23,spi_shift_reg_inst_n_24,spi_shift_reg_inst_n_25,spi_shift_reg_inst_n_26,spi_shift_reg_inst_n_27,spi_shift_reg_inst_n_28,spi_shift_reg_inst_n_29,spi_shift_reg_inst_n_30,spi_shift_reg_inst_n_31,spi_shift_reg_inst_n_32}),
        .\transmit_shift_register_reg[15]_0 (\transmit_shift_register_reg[15] ),
        .\transmit_shift_register_reg[15]_1 (p_1_in));
endmodule

(* ORIG_REF_NAME = "spi_shift_reg" *) 
module design_1_SPI_Master_0_0_spi_shift_reg
   (mosi,
    SR,
    D,
    \transmit_shift_register_reg[14]_0 ,
    s00_axi_aclk,
    \transmit_shift_register_reg[15]_0 ,
    s00_axi_aresetn,
    sel0,
    SPI_STATUS_REG,
    Q,
    \axi_rdata_reg[15] ,
    \axi_rdata_reg[1] ,
    mosi_reg_0,
    assert_cs,
    E,
    \transmit_shift_register_reg[15]_1 ,
    \receive_shift_register_reg[15]_0 ,
    miso,
    \rx_data_reg[15]_0 );
  output mosi;
  output [0:0]SR;
  output [15:0]D;
  output [14:0]\transmit_shift_register_reg[14]_0 ;
  input s00_axi_aclk;
  input \transmit_shift_register_reg[15]_0 ;
  input s00_axi_aresetn;
  input [2:0]sel0;
  input [1:0]SPI_STATUS_REG;
  input [7:0]Q;
  input [15:0]\axi_rdata_reg[15] ;
  input \axi_rdata_reg[1] ;
  input mosi_reg_0;
  input assert_cs;
  input [0:0]E;
  input [15:0]\transmit_shift_register_reg[15]_1 ;
  input [0:0]\receive_shift_register_reg[15]_0 ;
  input miso;
  input [0:0]\rx_data_reg[15]_0 ;

  wire [15:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [1:0]SPI_STATUS_REG;
  wire [0:0]SR;
  wire assert_cs;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire [15:0]\axi_rdata_reg[15] ;
  wire \axi_rdata_reg[1] ;
  wire [15:0]data5;
  wire miso;
  wire mosi;
  wire mosi_i_1_n_0;
  wire mosi_reg_0;
  wire p_0_in;
  wire [15:0]receive_shift_register;
  wire [0:0]\receive_shift_register_reg[15]_0 ;
  wire [0:0]\rx_data_reg[15]_0 ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire [2:0]sel0;
  wire [14:0]\transmit_shift_register_reg[14]_0 ;
  wire \transmit_shift_register_reg[15]_0 ;
  wire [15:0]\transmit_shift_register_reg[15]_1 ;

  LUT5 #(
    .INIT(32'hB8888888)) 
    \axi_rdata[0]_i_1 
       (.I0(\axi_rdata[0]_i_2_n_0 ),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(SPI_STATUS_REG[0]),
        .I4(sel0[0]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[0]_i_2 
       (.I0(Q[0]),
        .I1(sel0[1]),
        .I2(data5[0]),
        .I3(sel0[0]),
        .I4(\axi_rdata_reg[15] [0]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[10]_i_1 
       (.I0(sel0[2]),
        .I1(sel0[1]),
        .I2(data5[10]),
        .I3(sel0[0]),
        .I4(\axi_rdata_reg[15] [10]),
        .O(D[10]));
  LUT5 #(
    .INIT(32'h00C000AF)) 
    \axi_rdata[11]_i_1 
       (.I0(\axi_rdata_reg[15] [11]),
        .I1(data5[11]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .O(D[11]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[12]_i_1 
       (.I0(sel0[2]),
        .I1(sel0[1]),
        .I2(data5[12]),
        .I3(sel0[0]),
        .I4(\axi_rdata_reg[15] [12]),
        .O(D[12]));
  LUT5 #(
    .INIT(32'h00C000AF)) 
    \axi_rdata[13]_i_1 
       (.I0(\axi_rdata_reg[15] [13]),
        .I1(data5[13]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .O(D[13]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[14]_i_1 
       (.I0(sel0[2]),
        .I1(sel0[1]),
        .I2(data5[14]),
        .I3(sel0[0]),
        .I4(\axi_rdata_reg[15] [14]),
        .O(D[14]));
  LUT5 #(
    .INIT(32'h00C000AF)) 
    \axi_rdata[15]_i_1 
       (.I0(\axi_rdata_reg[15] [15]),
        .I1(data5[15]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .O(D[15]));
  LUT6 #(
    .INIT(64'hB8B88888BB88BBBB)) 
    \axi_rdata[1]_i_1 
       (.I0(\axi_rdata[1]_i_2_n_0 ),
        .I1(sel0[2]),
        .I2(SPI_STATUS_REG[1]),
        .I3(\axi_rdata_reg[1] ),
        .I4(sel0[1]),
        .I5(sel0[0]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[1]_i_2 
       (.I0(Q[1]),
        .I1(sel0[1]),
        .I2(data5[1]),
        .I3(sel0[0]),
        .I4(\axi_rdata_reg[15] [1]),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0A0AA8080000A808)) 
    \axi_rdata[2]_i_1 
       (.I0(sel0[2]),
        .I1(\axi_rdata_reg[15] [2]),
        .I2(sel0[0]),
        .I3(data5[2]),
        .I4(sel0[1]),
        .I5(Q[2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h0000CC00AA00F0FF)) 
    \axi_rdata[3]_i_1 
       (.I0(Q[3]),
        .I1(data5[3]),
        .I2(\axi_rdata_reg[15] [3]),
        .I3(sel0[2]),
        .I4(sel0[1]),
        .I5(sel0[0]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'h0A0AA8080000A808)) 
    \axi_rdata[4]_i_1 
       (.I0(sel0[2]),
        .I1(\axi_rdata_reg[15] [4]),
        .I2(sel0[0]),
        .I3(data5[4]),
        .I4(sel0[1]),
        .I5(Q[4]),
        .O(D[4]));
  LUT6 #(
    .INIT(64'h0000CC00AA00F0FF)) 
    \axi_rdata[5]_i_1 
       (.I0(Q[5]),
        .I1(data5[5]),
        .I2(\axi_rdata_reg[15] [5]),
        .I3(sel0[2]),
        .I4(sel0[1]),
        .I5(sel0[0]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'h0A0AA8080000A808)) 
    \axi_rdata[6]_i_1 
       (.I0(sel0[2]),
        .I1(\axi_rdata_reg[15] [6]),
        .I2(sel0[0]),
        .I3(data5[6]),
        .I4(sel0[1]),
        .I5(Q[6]),
        .O(D[6]));
  LUT6 #(
    .INIT(64'h0000CC00AA00F0FF)) 
    \axi_rdata[7]_i_1 
       (.I0(Q[7]),
        .I1(data5[7]),
        .I2(\axi_rdata_reg[15] [7]),
        .I3(sel0[2]),
        .I4(sel0[1]),
        .I5(sel0[0]),
        .O(D[7]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[8]_i_1 
       (.I0(sel0[2]),
        .I1(sel0[1]),
        .I2(data5[8]),
        .I3(sel0[0]),
        .I4(\axi_rdata_reg[15] [8]),
        .O(D[8]));
  LUT5 #(
    .INIT(32'h00C000AF)) 
    \axi_rdata[9]_i_1 
       (.I0(\axi_rdata_reg[15] [9]),
        .I1(data5[9]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .O(D[9]));
  LUT5 #(
    .INIT(32'hFFBF0080)) 
    mosi_i_1
       (.I0(p_0_in),
        .I1(SPI_STATUS_REG[0]),
        .I2(mosi_reg_0),
        .I3(assert_cs),
        .I4(mosi),
        .O(mosi_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    mosi_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(mosi_i_1_n_0),
        .Q(mosi),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(miso),
        .Q(receive_shift_register[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[9]),
        .Q(receive_shift_register[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[10]),
        .Q(receive_shift_register[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[11]),
        .Q(receive_shift_register[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[12]),
        .Q(receive_shift_register[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[13]),
        .Q(receive_shift_register[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[14]),
        .Q(receive_shift_register[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[0]),
        .Q(receive_shift_register[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[1]),
        .Q(receive_shift_register[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[2]),
        .Q(receive_shift_register[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[3]),
        .Q(receive_shift_register[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[4]),
        .Q(receive_shift_register[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[5]),
        .Q(receive_shift_register[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[6]),
        .Q(receive_shift_register[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[7]),
        .Q(receive_shift_register[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \receive_shift_register_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\receive_shift_register_reg[15]_0 ),
        .D(receive_shift_register[8]),
        .Q(receive_shift_register[9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[0]),
        .Q(data5[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[10]),
        .Q(data5[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[11]),
        .Q(data5[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[12]),
        .Q(data5[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[13]),
        .Q(data5[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[14]),
        .Q(data5[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[15]),
        .Q(data5[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[1]),
        .Q(data5[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[2]),
        .Q(data5[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[3]),
        .Q(data5[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[4]),
        .Q(data5[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[5]),
        .Q(data5[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[6]),
        .Q(data5[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[7]),
        .Q(data5[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[8]),
        .Q(data5[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_0 ),
        .D(receive_shift_register[9]),
        .Q(data5[9]),
        .R(SR));
  LUT2 #(
    .INIT(4'hB)) 
    sclk_i_1
       (.I0(\transmit_shift_register_reg[15]_0 ),
        .I1(s00_axi_aresetn),
        .O(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [0]),
        .Q(\transmit_shift_register_reg[14]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[10] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [10]),
        .Q(\transmit_shift_register_reg[14]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[11] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [11]),
        .Q(\transmit_shift_register_reg[14]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[12] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [12]),
        .Q(\transmit_shift_register_reg[14]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[13] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [13]),
        .Q(\transmit_shift_register_reg[14]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[14] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [14]),
        .Q(\transmit_shift_register_reg[14]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[15] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [15]),
        .Q(p_0_in),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [1]),
        .Q(\transmit_shift_register_reg[14]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [2]),
        .Q(\transmit_shift_register_reg[14]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [3]),
        .Q(\transmit_shift_register_reg[14]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [4]),
        .Q(\transmit_shift_register_reg[14]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [5]),
        .Q(\transmit_shift_register_reg[14]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [6]),
        .Q(\transmit_shift_register_reg[14]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [7]),
        .Q(\transmit_shift_register_reg[14]_0 [7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[8] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [8]),
        .Q(\transmit_shift_register_reg[14]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \transmit_shift_register_reg[9] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(\transmit_shift_register_reg[15]_1 [9]),
        .Q(\transmit_shift_register_reg[14]_0 [9]),
        .R(SR));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
