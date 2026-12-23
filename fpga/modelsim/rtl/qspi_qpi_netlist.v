// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Mon Dec 21 12:11:15 2026
// Host        : NPO140 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode timesim ./verilog/qspi_qpi.v
// Design      : qspi_slave_qpi444
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a35tftg256-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module IOBUF_UNIQ_BASE_
   (IO,
    O,
    I,
    T);
  inout IO;
  output O;
  input I;
  input T;

  wire I;
  wire IO;
  wire O;
  wire T;

  IBUF IBUF
       (.I(IO),
        .O(O));
  (* IOB = "TRUE" *) 
  OBUFT OBUFT
       (.I(I),
        .O(IO),
        .T(T));
endmodule

module IOBUF_HD1
   (IO,
    O,
    I,
    T);
  inout IO;
  output O;
  input I;
  input T;

  wire I;
  wire IO;
  wire O;
  wire T;

  IBUF IBUF
       (.I(IO),
        .O(O));
  (* IOB = "TRUE" *) 
  OBUFT OBUFT
       (.I(I),
        .O(IO),
        .T(T));
endmodule

module IOBUF_HD2
   (IO,
    O,
    I,
    T);
  inout IO;
  output O;
  input I;
  input T;

  wire I;
  wire IO;
  wire O;
  wire T;

  IBUF IBUF
       (.I(IO),
        .O(O));
  (* IOB = "TRUE" *) 
  OBUFT OBUFT
       (.I(I),
        .O(IO),
        .T(T));
endmodule

module IOBUF_HD3
   (IO,
    O,
    I,
    T);
  inout IO;
  output O;
  input I;
  input T;

  wire I;
  wire IO;
  wire O;
  wire T;

  IBUF IBUF
       (.I(IO),
        .O(O));
  (* IOB = "TRUE" *) 
  OBUFT OBUFT
       (.I(I),
        .O(IO),
        .T(T));
endmodule

(* BUF_AW = "12" *) (* CMD_READ = "8'b10101010" *) (* ECO_CHECKSUM = "8c837af5" *) 
(* NUM_WORDS = "4096" *) (* S_ADDR = "3'b010" *) (* S_CMD = "3'b001" *) 
(* S_DATA = "3'b011" *) (* S_DONE = "3'b100" *) (* S_IDLE = "3'b000" *) 
(* NotValidForBitStream *)
module qspi_slave_qpi444
   (sck,
    cs_n,
    qd,
    buf_addr,
    buf_rdata,
    frame_done);
  input sck;
  (* dont_touch = "yes" *) input cs_n;
  (* dont_touch = "yes" *) inout [3:0]qd;
  (* dont_touch = "yes" *) output [11:0]buf_addr;
  (* dont_touch = "yes" *) input [31:0]buf_rdata;
  (* dont_touch = "yes" *) output frame_done;

  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_2_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_2_n_0 ;
  wire \FSM_onehot_state[2]_i_3_n_0 ;
  wire \FSM_onehot_state[3]_i_1_n_0 ;
  wire \FSM_onehot_state[3]_i_2_n_0 ;
  wire \FSM_onehot_state[3]_i_3_n_0 ;
  wire \FSM_onehot_state[4]_i_10_n_0 ;
  wire \FSM_onehot_state[4]_i_1_n_0 ;
  wire \FSM_onehot_state[4]_i_2_n_0 ;
  wire \FSM_onehot_state[4]_i_3_n_0 ;
  wire \FSM_onehot_state[4]_i_4_n_0 ;
  wire \FSM_onehot_state[4]_i_5_n_0 ;
  wire \FSM_onehot_state[4]_i_6_n_0 ;
  wire \FSM_onehot_state[4]_i_7_n_0 ;
  wire \FSM_onehot_state[4]_i_8_n_0 ;
  wire \FSM_onehot_state[4]_i_9_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire \FSM_onehot_state_reg_n_0_[3] ;
  (* DONT_TOUCH *) wire [3:0]addr_nib_cnt;
  wire \addr_nib_cnt[0]_i_1_n_0 ;
  wire \addr_nib_cnt[1]_i_1_n_0 ;
  wire \addr_nib_cnt[2]_i_1_n_0 ;
  wire \addr_nib_cnt[3]_i_1_n_0 ;
  wire \addr_nib_cnt[3]_i_2_n_0 ;
  (* DONT_TOUCH *) wire [23:0]addr_shift;
  wire \addr_shift[0]_i_1_n_0 ;
  wire \addr_shift[10]_i_1_n_0 ;
  wire \addr_shift[11]_i_1_n_0 ;
  wire \addr_shift[12]_i_1_n_0 ;
  wire \addr_shift[13]_i_1_n_0 ;
  wire \addr_shift[14]_i_1_n_0 ;
  wire \addr_shift[15]_i_1_n_0 ;
  wire \addr_shift[16]_i_1_n_0 ;
  wire \addr_shift[17]_i_1_n_0 ;
  wire \addr_shift[18]_i_1_n_0 ;
  wire \addr_shift[19]_i_1_n_0 ;
  wire \addr_shift[1]_i_1_n_0 ;
  wire \addr_shift[20]_i_1_n_0 ;
  wire \addr_shift[21]_i_1_n_0 ;
  wire \addr_shift[22]_i_1_n_0 ;
  wire \addr_shift[23]_i_1_n_0 ;
  wire \addr_shift[2]_i_1_n_0 ;
  wire \addr_shift[3]_i_1_n_0 ;
  wire \addr_shift[4]_i_1_n_0 ;
  wire \addr_shift[5]_i_1_n_0 ;
  wire \addr_shift[6]_i_1_n_0 ;
  wire \addr_shift[7]_i_1_n_0 ;
  wire \addr_shift[8]_i_1_n_0 ;
  wire \addr_shift[9]_i_1_n_0 ;
  wire [11:0]buf_addr;
  (* DONT_TOUCH *) wire [11:0]buf_addr_OBUF;
  wire buf_addr_inferred_i_10_n_0;
  wire buf_addr_inferred_i_11_n_0;
  wire buf_addr_inferred_i_12_n_0;
  wire buf_addr_inferred_i_13_n_0;
  wire buf_addr_inferred_i_14_n_0;
  wire buf_addr_inferred_i_15_n_0;
  wire buf_addr_inferred_i_2_n_0;
  wire buf_addr_inferred_i_3_n_0;
  wire buf_addr_inferred_i_4_n_0;
  wire buf_addr_inferred_i_5_n_0;
  wire buf_addr_inferred_i_6_n_0;
  wire buf_addr_inferred_i_7_n_0;
  wire buf_addr_inferred_i_8_n_0;
  wire buf_addr_inferred_i_9_n_0;
  wire [31:0]buf_rdata;
  (* DONT_TOUCH *) wire [7:0]buf_rdata_IBUF;
  (* DONT_TOUCH *) wire [2:0]byte_cnt;
  wire \byte_cnt[0]_i_1_n_0 ;
  wire \byte_cnt[1]_i_1_n_0 ;
  wire \byte_cnt[2]_i_1_n_0 ;
  wire \byte_cnt[2]_i_2_n_0 ;
  (* DONT_TOUCH *) wire [7:0]cmd_shift;
  (* IOB = "TRUE" *) wire cs_n;
  (* DONT_TOUCH *) wire cs_n_IBUF;
  wire frame_done;
  (* DONT_TOUCH *) wire frame_done_OBUF;
  wire frame_done_i_1_n_0;
  wire frame_done_i_2_n_0;
  (* DONT_TOUCH *) wire [3:0]nib_cnt;
  wire \nib_cnt[0]_i_1_n_0 ;
  wire \nib_cnt[1]_i_1_n_0 ;
  wire \nib_cnt[2]_i_1_n_0 ;
  wire \nib_cnt[3]_i_1_n_0 ;
  wire \nib_cnt[3]_i_2_n_0 ;
  wire [7:4]p_1_in__0;
  (* DONT_TOUCH *) wire [3:0]p_2_in;
  (* DONT_TOUCH *) wire [3:0]p_3_in;
  (* DONT_TOUCH *) wire [3:0]p_4_in;
  (* DONT_TOUCH *) wire [3:0]p_5_in;
  (* DONT_TOUCH *) wire [3:0]p_6_in;
  (* DONT_TOUCH *) wire [3:0]p_7_in;
  (* DONT_TOUCH *) (* IOB = "TRUE" *) wire [3:0]qd;
  wire [3:0]qd_IBUF;
  wire \qd_TRI[0] ;
  (* DONT_TOUCH *) wire qd_oe;
  wire qd_oe_i_1_n_0;
  (* DONT_TOUCH *) wire [3:0]qd_out;
  wire \qd_out[0]_i_1_n_0 ;
  wire \qd_out[0]_i_2_n_0 ;
  wire \qd_out[0]_i_3_n_0 ;
  wire \qd_out[1]_i_1_n_0 ;
  wire \qd_out[1]_i_2_n_0 ;
  wire \qd_out[1]_i_3_n_0 ;
  wire \qd_out[2]_i_1_n_0 ;
  wire \qd_out[2]_i_2_n_0 ;
  wire \qd_out[2]_i_3_n_0 ;
  wire \qd_out[3]_i_1_n_0 ;
  wire \qd_out[3]_i_2_n_0 ;
  wire \qd_out[3]_i_3_n_0 ;
  wire sck;
  wire sck_IBUF;
  wire sck_IBUF_BUFG;
  (* DONT_TOUCH *) wire [2:0]state;
  (* DONT_TOUCH *) wire [11:0]word_cnt;
  wire \word_cnt[0]_i_1_n_0 ;
  wire \word_cnt[10]_i_1_n_0 ;
  wire \word_cnt[11]_i_1_n_0 ;
  wire \word_cnt[1]_i_1_n_0 ;
  wire \word_cnt[2]_i_1_n_0 ;
  wire \word_cnt[3]_i_1_n_0 ;
  wire \word_cnt[3]_i_3_n_0 ;
  wire \word_cnt[3]_i_4_n_0 ;
  wire \word_cnt[4]_i_1_n_0 ;
  wire \word_cnt[5]_i_1_n_0 ;
  wire \word_cnt[6]_i_1_n_0 ;
  wire \word_cnt[7]_i_1_n_0 ;
  wire \word_cnt[8]_i_1_n_0 ;
  wire \word_cnt[9]_i_1_n_0 ;
  wire [11:0]word_cnt__0;
  wire \word_cnt_reg[3]_i_2_n_0 ;
  wire \word_cnt_reg[7]_i_2_n_0 ;
  wire [3:0]NLW_buf_addr_inferred_i_1_CO_UNCONNECTED;
  wire [2:0]NLW_buf_addr_inferred_i_2_CO_UNCONNECTED;
  wire [2:0]NLW_buf_addr_inferred_i_3_CO_UNCONNECTED;
  wire [3:0]\NLW_word_cnt_reg[11]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_word_cnt_reg[3]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_word_cnt_reg[7]_i_2_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hCCCCCCCC00C088C8)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(\FSM_onehot_state_reg_n_0_[3] ),
        .I3(\FSM_onehot_state[4]_i_2_n_0 ),
        .I4(\FSM_onehot_state[3]_i_3_n_0 ),
        .I5(\FSM_onehot_state[3]_i_2_n_0 ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFBFBFFFBAAAAAAAA)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(\FSM_onehot_state[1]_i_2_n_0 ),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state[3]_i_3_n_0 ),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFB)) 
    \FSM_onehot_state[1]_i_2 
       (.I0(state[2]),
        .I1(nib_cnt[0]),
        .I2(nib_cnt[1]),
        .I3(nib_cnt[3]),
        .I4(nib_cnt[2]),
        .O(\FSM_onehot_state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF700FFFFF700F700)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state[2]_i_2_n_0 ),
        .I1(\FSM_onehot_state[3]_i_3_n_0 ),
        .I2(\FSM_onehot_state[3]_i_2_n_0 ),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state[4]_i_3_n_0 ),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0100FFFF)) 
    \FSM_onehot_state[2]_i_2 
       (.I0(\FSM_onehot_state[4]_i_7_n_0 ),
        .I1(\FSM_onehot_state[4]_i_6_n_0 ),
        .I2(\FSM_onehot_state[4]_i_5_n_0 ),
        .I3(\FSM_onehot_state[2]_i_3_n_0 ),
        .I4(\FSM_onehot_state_reg_n_0_[3] ),
        .O(\FSM_onehot_state[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \FSM_onehot_state[2]_i_3 
       (.I0(byte_cnt[2]),
        .I1(byte_cnt[1]),
        .I2(byte_cnt[0]),
        .O(\FSM_onehot_state[2]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFBFBF000)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(\FSM_onehot_state[3]_i_2_n_0 ),
        .I1(\FSM_onehot_state[4]_i_2_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .I4(\FSM_onehot_state_reg_n_0_[3] ),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEFFFFAAAAAAAA)) 
    \FSM_onehot_state[3]_i_2 
       (.I0(state[2]),
        .I1(nib_cnt[2]),
        .I2(nib_cnt[3]),
        .I3(nib_cnt[1]),
        .I4(nib_cnt[0]),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h1000)) 
    \FSM_onehot_state[3]_i_3 
       (.I0(addr_nib_cnt[3]),
        .I1(addr_nib_cnt[1]),
        .I2(addr_nib_cnt[2]),
        .I3(addr_nib_cnt[0]),
        .O(\FSM_onehot_state[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF88F88888)) 
    \FSM_onehot_state[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(\FSM_onehot_state[4]_i_2_n_0 ),
        .I2(\FSM_onehot_state[4]_i_3_n_0 ),
        .I3(\FSM_onehot_state[4]_i_4_n_0 ),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .I5(state[2]),
        .O(\FSM_onehot_state[4]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_onehot_state[4]_i_10 
       (.I0(cmd_shift[3]),
        .I1(qd_IBUF[0]),
        .O(\FSM_onehot_state[4]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    \FSM_onehot_state[4]_i_2 
       (.I0(byte_cnt[0]),
        .I1(byte_cnt[1]),
        .I2(byte_cnt[2]),
        .I3(\FSM_onehot_state[4]_i_5_n_0 ),
        .I4(\FSM_onehot_state[4]_i_6_n_0 ),
        .I5(\FSM_onehot_state[4]_i_7_n_0 ),
        .O(\FSM_onehot_state[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEFFFFFFFFFFFF)) 
    \FSM_onehot_state[4]_i_3 
       (.I0(\FSM_onehot_state[4]_i_4_n_0 ),
        .I1(cmd_shift[2]),
        .I2(cmd_shift[0]),
        .I3(\FSM_onehot_state[4]_i_8_n_0 ),
        .I4(\FSM_onehot_state[4]_i_9_n_0 ),
        .I5(\FSM_onehot_state[4]_i_10_n_0 ),
        .O(\FSM_onehot_state[4]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFEFF)) 
    \FSM_onehot_state[4]_i_4 
       (.I0(nib_cnt[2]),
        .I1(nib_cnt[3]),
        .I2(nib_cnt[1]),
        .I3(nib_cnt[0]),
        .O(\FSM_onehot_state[4]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_onehot_state[4]_i_5 
       (.I0(word_cnt[5]),
        .I1(word_cnt[4]),
        .I2(word_cnt[7]),
        .I3(word_cnt[11]),
        .O(\FSM_onehot_state[4]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_onehot_state[4]_i_6 
       (.I0(word_cnt[10]),
        .I1(word_cnt[9]),
        .I2(word_cnt[8]),
        .I3(word_cnt[6]),
        .O(\FSM_onehot_state[4]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_onehot_state[4]_i_7 
       (.I0(word_cnt[3]),
        .I1(word_cnt[2]),
        .I2(word_cnt[1]),
        .I3(word_cnt[0]),
        .O(\FSM_onehot_state[4]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \FSM_onehot_state[4]_i_8 
       (.I0(qd_IBUF[2]),
        .I1(qd_IBUF[3]),
        .O(\FSM_onehot_state[4]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \FSM_onehot_state[4]_i_9 
       (.I0(cmd_shift[1]),
        .I1(qd_IBUF[1]),
        .O(\FSM_onehot_state[4]_i_9_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:00001,S_CMD:00010,S_ADDR:00100,S_DATA:01000,S_DONE:10000" *) 
  FDPE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .PRE(cs_n_IBUF),
        .Q(\FSM_onehot_state_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "S_IDLE:00001,S_CMD:00010,S_ADDR:00100,S_DATA:01000,S_DONE:10000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ));
  (* FSM_ENCODED_STATES = "S_IDLE:00001,S_CMD:00010,S_ADDR:00100,S_DATA:01000,S_DONE:10000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ));
  (* FSM_ENCODED_STATES = "S_IDLE:00001,S_CMD:00010,S_ADDR:00100,S_DATA:01000,S_DONE:10000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(\FSM_onehot_state[3]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[3] ));
  (* FSM_ENCODED_STATES = "S_IDLE:00001,S_CMD:00010,S_ADDR:00100,S_DATA:01000,S_DONE:10000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(\FSM_onehot_state[4]_i_1_n_0 ),
        .Q(state[2]));
  LUT3 #(
    .INIT(8'h83)) 
    \addr_nib_cnt[0]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(addr_nib_cnt[0]),
        .I2(state[0]),
        .O(\addr_nib_cnt[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAA00AA0000F3FF00)) 
    \addr_nib_cnt[1]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(addr_nib_cnt[2]),
        .I2(addr_nib_cnt[3]),
        .I3(addr_nib_cnt[1]),
        .I4(addr_nib_cnt[0]),
        .I5(state[0]),
        .O(\addr_nib_cnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA00000FCFF000)) 
    \addr_nib_cnt[2]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(addr_nib_cnt[3]),
        .I2(addr_nib_cnt[0]),
        .I3(addr_nib_cnt[1]),
        .I4(addr_nib_cnt[2]),
        .I5(state[0]),
        .O(\addr_nib_cnt[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h06)) 
    \addr_nib_cnt[3]_i_1 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(state[2]),
        .O(\addr_nib_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8BBBBBBB30000000)) 
    \addr_nib_cnt[3]_i_2 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_nib_cnt[0]),
        .I3(addr_nib_cnt[1]),
        .I4(addr_nib_cnt[2]),
        .I5(addr_nib_cnt[3]),
        .O(\addr_nib_cnt[3]_i_2_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_nib_cnt_reg[0] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_nib_cnt[0]_i_1_n_0 ),
        .Q(addr_nib_cnt[0]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_nib_cnt_reg[1] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_nib_cnt[1]_i_1_n_0 ),
        .Q(addr_nib_cnt[1]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_nib_cnt_reg[2] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_nib_cnt[2]_i_1_n_0 ),
        .Q(addr_nib_cnt[2]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_nib_cnt_reg[3] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_nib_cnt[3]_i_2_n_0 ),
        .Q(addr_nib_cnt[3]));
  LUT4 #(
    .INIT(16'hE444)) 
    \addr_shift[0]_i_1 
       (.I0(state[0]),
        .I1(qd_IBUF[0]),
        .I2(\FSM_onehot_state[4]_i_3_n_0 ),
        .I3(addr_shift[0]),
        .O(\addr_shift[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[10]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[10]),
        .I3(addr_shift[6]),
        .O(\addr_shift[10]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[11]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[11]),
        .I3(addr_shift[7]),
        .O(\addr_shift[11]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[12]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[12]),
        .I3(addr_shift[8]),
        .O(\addr_shift[12]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \addr_shift[13]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(addr_shift[13]),
        .I2(state[0]),
        .I3(addr_shift[9]),
        .O(\addr_shift[13]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[14]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[14]),
        .I3(addr_shift[10]),
        .O(\addr_shift[14]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[15]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[15]),
        .I3(addr_shift[11]),
        .O(\addr_shift[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[16]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[16]),
        .I3(addr_shift[12]),
        .O(\addr_shift[16]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[17]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[17]),
        .I3(addr_shift[13]),
        .O(\addr_shift[17]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[18]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[18]),
        .I3(addr_shift[14]),
        .O(\addr_shift[18]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[19]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[19]),
        .I3(addr_shift[15]),
        .O(\addr_shift[19]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hE444)) 
    \addr_shift[1]_i_1 
       (.I0(state[0]),
        .I1(qd_IBUF[1]),
        .I2(\FSM_onehot_state[4]_i_3_n_0 ),
        .I3(addr_shift[1]),
        .O(\addr_shift[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \addr_shift[20]_i_1 
       (.I0(addr_shift[20]),
        .I1(\FSM_onehot_state[4]_i_3_n_0 ),
        .I2(state[0]),
        .I3(addr_shift[16]),
        .O(\addr_shift[20]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[21]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[21]),
        .I3(addr_shift[17]),
        .O(\addr_shift[21]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[22]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[22]),
        .I3(addr_shift[18]),
        .O(\addr_shift[22]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \addr_shift[23]_i_1 
       (.I0(addr_shift[23]),
        .I1(\FSM_onehot_state[4]_i_3_n_0 ),
        .I2(state[0]),
        .I3(addr_shift[19]),
        .O(\addr_shift[23]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hE444)) 
    \addr_shift[2]_i_1 
       (.I0(state[0]),
        .I1(qd_IBUF[2]),
        .I2(\FSM_onehot_state[4]_i_3_n_0 ),
        .I3(addr_shift[2]),
        .O(\addr_shift[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hE444)) 
    \addr_shift[3]_i_1 
       (.I0(state[0]),
        .I1(qd_IBUF[3]),
        .I2(\FSM_onehot_state[4]_i_3_n_0 ),
        .I3(addr_shift[3]),
        .O(\addr_shift[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[4]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[4]),
        .I3(addr_shift[0]),
        .O(\addr_shift[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[5]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[5]),
        .I3(addr_shift[1]),
        .O(\addr_shift[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[6]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[6]),
        .I3(addr_shift[2]),
        .O(\addr_shift[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[7]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[7]),
        .I3(addr_shift[3]),
        .O(\addr_shift[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[8]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[8]),
        .I3(addr_shift[4]),
        .O(\addr_shift[8]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB380)) 
    \addr_shift[9]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(state[0]),
        .I2(addr_shift[9]),
        .I3(addr_shift[5]),
        .O(\addr_shift[9]_i_1_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[0] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[0]_i_1_n_0 ),
        .Q(addr_shift[0]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[10] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[10]_i_1_n_0 ),
        .Q(addr_shift[10]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[11] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[11]_i_1_n_0 ),
        .Q(addr_shift[11]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[12] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[12]_i_1_n_0 ),
        .Q(addr_shift[12]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[13] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[13]_i_1_n_0 ),
        .Q(addr_shift[13]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[14] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[14]_i_1_n_0 ),
        .Q(addr_shift[14]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[15] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[15]_i_1_n_0 ),
        .Q(addr_shift[15]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[16] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[16]_i_1_n_0 ),
        .Q(addr_shift[16]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[17] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[17]_i_1_n_0 ),
        .Q(addr_shift[17]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[18] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[18]_i_1_n_0 ),
        .Q(addr_shift[18]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[19] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[19]_i_1_n_0 ),
        .Q(addr_shift[19]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[1] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[1]_i_1_n_0 ),
        .Q(addr_shift[1]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[20] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[20]_i_1_n_0 ),
        .Q(addr_shift[20]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[21] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[21]_i_1_n_0 ),
        .Q(addr_shift[21]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[22] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[22]_i_1_n_0 ),
        .Q(addr_shift[22]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[23] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[23]_i_1_n_0 ),
        .Q(addr_shift[23]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[2] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[2]_i_1_n_0 ),
        .Q(addr_shift[2]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[3] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[3]_i_1_n_0 ),
        .Q(addr_shift[3]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[4] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[4]_i_1_n_0 ),
        .Q(addr_shift[4]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[5] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[5]_i_1_n_0 ),
        .Q(addr_shift[5]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[6] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[6]_i_1_n_0 ),
        .Q(addr_shift[6]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[7] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[7]_i_1_n_0 ),
        .Q(addr_shift[7]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[8] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[8]_i_1_n_0 ),
        .Q(addr_shift[8]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \addr_shift_reg[9] 
       (.C(sck_IBUF_BUFG),
        .CE(\addr_nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\addr_shift[9]_i_1_n_0 ),
        .Q(addr_shift[9]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[0]_inst 
       (.I(buf_addr_OBUF[0]),
        .O(buf_addr[0]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[10]_inst 
       (.I(buf_addr_OBUF[10]),
        .O(buf_addr[10]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[11]_inst 
       (.I(buf_addr_OBUF[11]),
        .O(buf_addr[11]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[1]_inst 
       (.I(buf_addr_OBUF[1]),
        .O(buf_addr[1]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[2]_inst 
       (.I(buf_addr_OBUF[2]),
        .O(buf_addr[2]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[3]_inst 
       (.I(buf_addr_OBUF[3]),
        .O(buf_addr[3]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[4]_inst 
       (.I(buf_addr_OBUF[4]),
        .O(buf_addr[4]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[5]_inst 
       (.I(buf_addr_OBUF[5]),
        .O(buf_addr[5]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[6]_inst 
       (.I(buf_addr_OBUF[6]),
        .O(buf_addr[6]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[7]_inst 
       (.I(buf_addr_OBUF[7]),
        .O(buf_addr[7]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[8]_inst 
       (.I(buf_addr_OBUF[8]),
        .O(buf_addr[8]));
  (* DONT_TOUCH *) 
  OBUF \buf_addr_OBUF[9]_inst 
       (.I(buf_addr_OBUF[9]),
        .O(buf_addr[9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 buf_addr_inferred_i_1
       (.CI(buf_addr_inferred_i_2_n_0),
        .CO(NLW_buf_addr_inferred_i_1_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,addr_shift[12:10]}),
        .O(buf_addr_OBUF[11:8]),
        .S({buf_addr_inferred_i_4_n_0,buf_addr_inferred_i_5_n_0,buf_addr_inferred_i_6_n_0,buf_addr_inferred_i_7_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_10
       (.I0(addr_shift[7]),
        .I1(word_cnt[5]),
        .O(buf_addr_inferred_i_10_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_11
       (.I0(addr_shift[6]),
        .I1(word_cnt[4]),
        .O(buf_addr_inferred_i_11_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_12
       (.I0(addr_shift[5]),
        .I1(word_cnt[3]),
        .O(buf_addr_inferred_i_12_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_13
       (.I0(addr_shift[4]),
        .I1(word_cnt[2]),
        .O(buf_addr_inferred_i_13_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_14
       (.I0(addr_shift[3]),
        .I1(word_cnt[1]),
        .O(buf_addr_inferred_i_14_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_15
       (.I0(addr_shift[2]),
        .I1(word_cnt[0]),
        .O(buf_addr_inferred_i_15_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 buf_addr_inferred_i_2
       (.CI(buf_addr_inferred_i_3_n_0),
        .CO({buf_addr_inferred_i_2_n_0,NLW_buf_addr_inferred_i_2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(addr_shift[9:6]),
        .O(buf_addr_OBUF[7:4]),
        .S({buf_addr_inferred_i_8_n_0,buf_addr_inferred_i_9_n_0,buf_addr_inferred_i_10_n_0,buf_addr_inferred_i_11_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 buf_addr_inferred_i_3
       (.CI(1'b0),
        .CO({buf_addr_inferred_i_3_n_0,NLW_buf_addr_inferred_i_3_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(addr_shift[5:2]),
        .O(buf_addr_OBUF[3:0]),
        .S({buf_addr_inferred_i_12_n_0,buf_addr_inferred_i_13_n_0,buf_addr_inferred_i_14_n_0,buf_addr_inferred_i_15_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_4
       (.I0(word_cnt[11]),
        .I1(addr_shift[13]),
        .O(buf_addr_inferred_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_5
       (.I0(addr_shift[12]),
        .I1(word_cnt[10]),
        .O(buf_addr_inferred_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_6
       (.I0(addr_shift[11]),
        .I1(word_cnt[9]),
        .O(buf_addr_inferred_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_7
       (.I0(addr_shift[10]),
        .I1(word_cnt[8]),
        .O(buf_addr_inferred_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_8
       (.I0(addr_shift[9]),
        .I1(word_cnt[7]),
        .O(buf_addr_inferred_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    buf_addr_inferred_i_9
       (.I0(addr_shift[8]),
        .I1(word_cnt[6]),
        .O(buf_addr_inferred_i_9_n_0));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[0]_inst 
       (.I(buf_rdata[0]),
        .O(buf_rdata_IBUF[0]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[10]_inst 
       (.I(buf_rdata[10]),
        .O(p_6_in[2]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[11]_inst 
       (.I(buf_rdata[11]),
        .O(p_6_in[3]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[12]_inst 
       (.I(buf_rdata[12]),
        .O(p_7_in[0]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[13]_inst 
       (.I(buf_rdata[13]),
        .O(p_7_in[1]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[14]_inst 
       (.I(buf_rdata[14]),
        .O(p_7_in[2]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[15]_inst 
       (.I(buf_rdata[15]),
        .O(p_7_in[3]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[16]_inst 
       (.I(buf_rdata[16]),
        .O(p_4_in[0]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[17]_inst 
       (.I(buf_rdata[17]),
        .O(p_4_in[1]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[18]_inst 
       (.I(buf_rdata[18]),
        .O(p_4_in[2]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[19]_inst 
       (.I(buf_rdata[19]),
        .O(p_4_in[3]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[1]_inst 
       (.I(buf_rdata[1]),
        .O(buf_rdata_IBUF[1]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[20]_inst 
       (.I(buf_rdata[20]),
        .O(p_5_in[0]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[21]_inst 
       (.I(buf_rdata[21]),
        .O(p_5_in[1]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[22]_inst 
       (.I(buf_rdata[22]),
        .O(p_5_in[2]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[23]_inst 
       (.I(buf_rdata[23]),
        .O(p_5_in[3]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[24]_inst 
       (.I(buf_rdata[24]),
        .O(p_2_in[0]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[25]_inst 
       (.I(buf_rdata[25]),
        .O(p_2_in[1]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[26]_inst 
       (.I(buf_rdata[26]),
        .O(p_2_in[2]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[27]_inst 
       (.I(buf_rdata[27]),
        .O(p_2_in[3]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[28]_inst 
       (.I(buf_rdata[28]),
        .O(p_3_in[0]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[29]_inst 
       (.I(buf_rdata[29]),
        .O(p_3_in[1]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[2]_inst 
       (.I(buf_rdata[2]),
        .O(buf_rdata_IBUF[2]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[30]_inst 
       (.I(buf_rdata[30]),
        .O(p_3_in[2]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[31]_inst 
       (.I(buf_rdata[31]),
        .O(p_3_in[3]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[3]_inst 
       (.I(buf_rdata[3]),
        .O(buf_rdata_IBUF[3]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[4]_inst 
       (.I(buf_rdata[4]),
        .O(buf_rdata_IBUF[4]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[5]_inst 
       (.I(buf_rdata[5]),
        .O(buf_rdata_IBUF[5]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[6]_inst 
       (.I(buf_rdata[6]),
        .O(buf_rdata_IBUF[6]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[7]_inst 
       (.I(buf_rdata[7]),
        .O(buf_rdata_IBUF[7]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[8]_inst 
       (.I(buf_rdata[8]),
        .O(p_6_in[0]));
  (* DONT_TOUCH *) 
  IBUF \buf_rdata_IBUF[9]_inst 
       (.I(buf_rdata[9]),
        .O(p_6_in[1]));
  LUT6 #(
    .INIT(64'h0000FFFFEFFF0000)) 
    \byte_cnt[0]_i_1 
       (.I0(addr_nib_cnt[3]),
        .I1(addr_nib_cnt[1]),
        .I2(addr_nib_cnt[2]),
        .I3(addr_nib_cnt[0]),
        .I4(byte_cnt[0]),
        .I5(state[0]),
        .O(\byte_cnt[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h34C4)) 
    \byte_cnt[1]_i_1 
       (.I0(\FSM_onehot_state[3]_i_3_n_0 ),
        .I1(byte_cnt[1]),
        .I2(state[0]),
        .I3(byte_cnt[0]),
        .O(\byte_cnt[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \byte_cnt[2]_i_1 
       (.I0(state[1]),
        .I1(state[2]),
        .O(\byte_cnt[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h34C4C4C4)) 
    \byte_cnt[2]_i_2 
       (.I0(\FSM_onehot_state[3]_i_3_n_0 ),
        .I1(byte_cnt[2]),
        .I2(state[0]),
        .I3(byte_cnt[1]),
        .I4(byte_cnt[0]),
        .O(\byte_cnt[2]_i_2_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \byte_cnt_reg[0] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\byte_cnt[0]_i_1_n_0 ),
        .Q(byte_cnt[0]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \byte_cnt_reg[1] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\byte_cnt[1]_i_1_n_0 ),
        .Q(byte_cnt[1]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \byte_cnt_reg[2] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\byte_cnt[2]_i_2_n_0 ),
        .Q(byte_cnt[2]));
  LUT2 #(
    .INIT(4'h8)) 
    \cmd_shift[4]_i_1 
       (.I0(state[0]),
        .I1(cmd_shift[0]),
        .O(p_1_in__0[4]));
  LUT2 #(
    .INIT(4'h8)) 
    \cmd_shift[5]_i_1 
       (.I0(state[0]),
        .I1(cmd_shift[1]),
        .O(p_1_in__0[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \cmd_shift[6]_i_1 
       (.I0(state[0]),
        .I1(cmd_shift[2]),
        .O(p_1_in__0[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \cmd_shift[7]_i_1 
       (.I0(state[0]),
        .I1(cmd_shift[3]),
        .O(p_1_in__0[7]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cmd_shift_reg[0] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(qd_IBUF[0]),
        .Q(cmd_shift[0]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cmd_shift_reg[1] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(qd_IBUF[1]),
        .Q(cmd_shift[1]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cmd_shift_reg[2] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(qd_IBUF[2]),
        .Q(cmd_shift[2]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cmd_shift_reg[3] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(qd_IBUF[3]),
        .Q(cmd_shift[3]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cmd_shift_reg[4] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(p_1_in__0[4]),
        .Q(cmd_shift[4]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cmd_shift_reg[5] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(p_1_in__0[5]),
        .Q(cmd_shift[5]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cmd_shift_reg[6] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(p_1_in__0[6]),
        .Q(cmd_shift[6]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \cmd_shift_reg[7] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(p_1_in__0[7]),
        .Q(cmd_shift[7]));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  IBUF cs_n_IBUF_inst
       (.I(cs_n),
        .O(cs_n_IBUF));
  (* DONT_TOUCH *) 
  OBUF frame_done_OBUF_inst
       (.I(frame_done_OBUF),
        .O(frame_done));
  LUT3 #(
    .INIT(8'h41)) 
    frame_done_i_1
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .O(frame_done_i_1_n_0));
  LUT3 #(
    .INIT(8'hA8)) 
    frame_done_i_2
       (.I0(state[1]),
        .I1(\FSM_onehot_state[4]_i_2_n_0 ),
        .I2(frame_done_OBUF),
        .O(frame_done_i_2_n_0));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE frame_done_reg
       (.C(sck_IBUF_BUFG),
        .CE(frame_done_i_1_n_0),
        .CLR(cs_n_IBUF),
        .D(frame_done_i_2_n_0),
        .Q(frame_done_OBUF));
  LUT2 #(
    .INIT(4'h7)) 
    \nib_cnt[0]_i_1 
       (.I0(state[0]),
        .I1(nib_cnt[0]),
        .O(\nib_cnt[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00A8AA00)) 
    \nib_cnt[1]_i_1 
       (.I0(state[0]),
        .I1(nib_cnt[2]),
        .I2(nib_cnt[3]),
        .I3(nib_cnt[1]),
        .I4(nib_cnt[0]),
        .O(\nib_cnt[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h7800)) 
    \nib_cnt[2]_i_1 
       (.I0(nib_cnt[0]),
        .I1(nib_cnt[1]),
        .I2(nib_cnt[2]),
        .I3(state[0]),
        .O(\nib_cnt[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \nib_cnt[3]_i_1 
       (.I0(state[1]),
        .I1(state[2]),
        .O(\nib_cnt[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \nib_cnt[3]_i_2 
       (.I0(state[0]),
        .I1(nib_cnt[2]),
        .I2(nib_cnt[1]),
        .I3(nib_cnt[0]),
        .I4(nib_cnt[3]),
        .O(\nib_cnt[3]_i_2_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \nib_cnt_reg[0] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\nib_cnt[0]_i_1_n_0 ),
        .Q(nib_cnt[0]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \nib_cnt_reg[1] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\nib_cnt[1]_i_1_n_0 ),
        .Q(nib_cnt[1]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \nib_cnt_reg[2] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\nib_cnt[2]_i_1_n_0 ),
        .Q(nib_cnt[2]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \nib_cnt_reg[3] 
       (.C(sck_IBUF_BUFG),
        .CE(\nib_cnt[3]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\nib_cnt[3]_i_2_n_0 ),
        .Q(nib_cnt[3]));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  IOBUF_UNIQ_BASE_ \qd_IOBUF[0]_inst 
       (.I(qd_out[0]),
        .IO(qd[0]),
        .O(qd_IBUF[0]),
        .T(\qd_TRI[0] ));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  IOBUF_HD1 \qd_IOBUF[1]_inst 
       (.I(qd_out[1]),
        .IO(qd[1]),
        .O(qd_IBUF[1]),
        .T(\qd_TRI[0] ));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  IOBUF_HD2 \qd_IOBUF[2]_inst 
       (.I(qd_out[2]),
        .IO(qd[2]),
        .O(qd_IBUF[2]),
        .T(\qd_TRI[0] ));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  IOBUF_HD3 \qd_IOBUF[3]_inst 
       (.I(qd_out[3]),
        .IO(qd[3]),
        .O(qd_IBUF[3]),
        .T(\qd_TRI[0] ));
  LUT1 #(
    .INIT(2'h1)) 
    \qd_IOBUF[3]_inst_i_1 
       (.I0(qd_oe),
        .O(\qd_TRI[0] ));
  LUT3 #(
    .INIT(8'h40)) 
    qd_oe_i_1
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .O(qd_oe_i_1_n_0));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  (* KEEP = "yes" *) 
  (* XILINX_LEGACY_PRIM = "FDC_1" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:CE" *) 
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    qd_oe_reg
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(qd_oe_i_1_n_0),
        .Q(qd_oe));
  LUT6 #(
    .INIT(64'h1000100000003000)) 
    \qd_out[0]_i_1 
       (.I0(\qd_out[0]_i_2_n_0 ),
        .I1(state[2]),
        .I2(state[0]),
        .I3(state[1]),
        .I4(\qd_out[0]_i_3_n_0 ),
        .I5(byte_cnt[2]),
        .O(\qd_out[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \qd_out[0]_i_2 
       (.I0(p_2_in[0]),
        .I1(p_3_in[0]),
        .I2(byte_cnt[1]),
        .I3(p_4_in[0]),
        .I4(byte_cnt[0]),
        .I5(p_5_in[0]),
        .O(\qd_out[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \qd_out[0]_i_3 
       (.I0(p_6_in[0]),
        .I1(p_7_in[0]),
        .I2(byte_cnt[1]),
        .I3(buf_rdata_IBUF[0]),
        .I4(byte_cnt[0]),
        .I5(buf_rdata_IBUF[4]),
        .O(\qd_out[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1000100000003000)) 
    \qd_out[1]_i_1 
       (.I0(\qd_out[1]_i_2_n_0 ),
        .I1(state[2]),
        .I2(state[0]),
        .I3(state[1]),
        .I4(\qd_out[1]_i_3_n_0 ),
        .I5(byte_cnt[2]),
        .O(\qd_out[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \qd_out[1]_i_2 
       (.I0(p_2_in[1]),
        .I1(p_3_in[1]),
        .I2(byte_cnt[1]),
        .I3(p_4_in[1]),
        .I4(byte_cnt[0]),
        .I5(p_5_in[1]),
        .O(\qd_out[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \qd_out[1]_i_3 
       (.I0(p_6_in[1]),
        .I1(p_7_in[1]),
        .I2(byte_cnt[1]),
        .I3(buf_rdata_IBUF[1]),
        .I4(byte_cnt[0]),
        .I5(buf_rdata_IBUF[5]),
        .O(\qd_out[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1000100000003000)) 
    \qd_out[2]_i_1 
       (.I0(\qd_out[2]_i_2_n_0 ),
        .I1(state[2]),
        .I2(state[0]),
        .I3(state[1]),
        .I4(\qd_out[2]_i_3_n_0 ),
        .I5(byte_cnt[2]),
        .O(\qd_out[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \qd_out[2]_i_2 
       (.I0(p_2_in[2]),
        .I1(p_3_in[2]),
        .I2(byte_cnt[1]),
        .I3(p_4_in[2]),
        .I4(byte_cnt[0]),
        .I5(p_5_in[2]),
        .O(\qd_out[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \qd_out[2]_i_3 
       (.I0(p_6_in[2]),
        .I1(p_7_in[2]),
        .I2(byte_cnt[1]),
        .I3(buf_rdata_IBUF[2]),
        .I4(byte_cnt[0]),
        .I5(buf_rdata_IBUF[6]),
        .O(\qd_out[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1000100000003000)) 
    \qd_out[3]_i_1 
       (.I0(\qd_out[3]_i_2_n_0 ),
        .I1(state[2]),
        .I2(state[0]),
        .I3(state[1]),
        .I4(\qd_out[3]_i_3_n_0 ),
        .I5(byte_cnt[2]),
        .O(\qd_out[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \qd_out[3]_i_2 
       (.I0(p_2_in[3]),
        .I1(p_3_in[3]),
        .I2(byte_cnt[1]),
        .I3(p_4_in[3]),
        .I4(byte_cnt[0]),
        .I5(p_5_in[3]),
        .O(\qd_out[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \qd_out[3]_i_3 
       (.I0(p_6_in[3]),
        .I1(p_7_in[3]),
        .I2(byte_cnt[1]),
        .I3(buf_rdata_IBUF[3]),
        .I4(byte_cnt[0]),
        .I5(buf_rdata_IBUF[7]),
        .O(\qd_out[3]_i_3_n_0 ));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  (* KEEP = "yes" *) 
  (* XILINX_LEGACY_PRIM = "FDC_1" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:CE" *) 
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \qd_out_reg[0] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(\qd_out[0]_i_1_n_0 ),
        .Q(qd_out[0]));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  (* KEEP = "yes" *) 
  (* XILINX_LEGACY_PRIM = "FDC_1" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:CE" *) 
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \qd_out_reg[1] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(\qd_out[1]_i_1_n_0 ),
        .Q(qd_out[1]));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  (* KEEP = "yes" *) 
  (* XILINX_LEGACY_PRIM = "FDC_1" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:CE" *) 
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \qd_out_reg[2] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(\qd_out[2]_i_1_n_0 ),
        .Q(qd_out[2]));
  (* DONT_TOUCH *) 
  (* IOB = "TRUE" *) 
  (* KEEP = "yes" *) 
  (* XILINX_LEGACY_PRIM = "FDC_1" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:CE" *) 
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \qd_out_reg[3] 
       (.C(sck_IBUF_BUFG),
        .CE(1'b1),
        .CLR(cs_n_IBUF),
        .D(\qd_out[3]_i_1_n_0 ),
        .Q(qd_out[3]));
  BUFG sck_IBUF_BUFG_inst
       (.I(sck_IBUF),
        .O(sck_IBUF_BUFG));
  IBUF sck_IBUF_inst
       (.I(sck),
        .O(sck_IBUF));
  LUT2 #(
    .INIT(4'hE)) 
    state_inferred_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .O(state[1]));
  LUT2 #(
    .INIT(4'hE)) 
    state_inferred_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .O(state[0]));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[0]_i_1 
       (.I0(word_cnt__0[0]),
        .I1(state[0]),
        .I2(word_cnt[0]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[10]_i_1 
       (.I0(word_cnt__0[10]),
        .I1(state[0]),
        .I2(word_cnt[10]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[10]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[11]_i_1 
       (.I0(word_cnt__0[11]),
        .I1(state[0]),
        .I2(word_cnt[11]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[11]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[1]_i_1 
       (.I0(word_cnt__0[1]),
        .I1(state[0]),
        .I2(word_cnt[1]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[2]_i_1 
       (.I0(word_cnt__0[2]),
        .I1(state[0]),
        .I2(word_cnt[2]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[3]_i_1 
       (.I0(word_cnt__0[3]),
        .I1(state[0]),
        .I2(word_cnt[3]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \word_cnt[3]_i_3 
       (.I0(word_cnt[0]),
        .I1(\word_cnt[3]_i_4_n_0 ),
        .I2(byte_cnt[2]),
        .I3(byte_cnt[1]),
        .I4(byte_cnt[0]),
        .O(\word_cnt[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF7FFF)) 
    \word_cnt[3]_i_4 
       (.I0(word_cnt[0]),
        .I1(word_cnt[1]),
        .I2(word_cnt[2]),
        .I3(word_cnt[3]),
        .I4(\FSM_onehot_state[4]_i_6_n_0 ),
        .I5(\FSM_onehot_state[4]_i_5_n_0 ),
        .O(\word_cnt[3]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[4]_i_1 
       (.I0(word_cnt__0[4]),
        .I1(state[0]),
        .I2(word_cnt[4]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[5]_i_1 
       (.I0(word_cnt__0[5]),
        .I1(state[0]),
        .I2(word_cnt[5]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[6]_i_1 
       (.I0(word_cnt__0[6]),
        .I1(state[0]),
        .I2(word_cnt[6]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[7]_i_1 
       (.I0(word_cnt__0[7]),
        .I1(state[0]),
        .I2(word_cnt[7]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[8]_i_1 
       (.I0(word_cnt__0[8]),
        .I1(state[0]),
        .I2(word_cnt[8]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[8]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88B8)) 
    \word_cnt[9]_i_1 
       (.I0(word_cnt__0[9]),
        .I1(state[0]),
        .I2(word_cnt[9]),
        .I3(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\word_cnt[9]_i_1_n_0 ));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[0] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[0]_i_1_n_0 ),
        .Q(word_cnt[0]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[10] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[10]_i_1_n_0 ),
        .Q(word_cnt[10]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[11] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[11]_i_1_n_0 ),
        .Q(word_cnt[11]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \word_cnt_reg[11]_i_2 
       (.CI(\word_cnt_reg[7]_i_2_n_0 ),
        .CO(\NLW_word_cnt_reg[11]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(word_cnt__0[11:8]),
        .S(word_cnt[11:8]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[1] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[1]_i_1_n_0 ),
        .Q(word_cnt[1]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[2] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[2]_i_1_n_0 ),
        .Q(word_cnt[2]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[3] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[3]_i_1_n_0 ),
        .Q(word_cnt[3]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \word_cnt_reg[3]_i_2 
       (.CI(1'b0),
        .CO({\word_cnt_reg[3]_i_2_n_0 ,\NLW_word_cnt_reg[3]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,word_cnt[0]}),
        .O(word_cnt__0[3:0]),
        .S({word_cnt[3:1],\word_cnt[3]_i_3_n_0 }));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[4] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[4]_i_1_n_0 ),
        .Q(word_cnt[4]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[5] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[5]_i_1_n_0 ),
        .Q(word_cnt[5]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[6] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[6]_i_1_n_0 ),
        .Q(word_cnt[6]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[7] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[7]_i_1_n_0 ),
        .Q(word_cnt[7]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \word_cnt_reg[7]_i_2 
       (.CI(\word_cnt_reg[3]_i_2_n_0 ),
        .CO({\word_cnt_reg[7]_i_2_n_0 ,\NLW_word_cnt_reg[7]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(word_cnt__0[7:4]),
        .S(word_cnt[7:4]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[8] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[8]_i_1_n_0 ),
        .Q(word_cnt[8]));
  (* DONT_TOUCH *) 
  (* KEEP = "yes" *) 
  FDCE \word_cnt_reg[9] 
       (.C(sck_IBUF_BUFG),
        .CE(\byte_cnt[2]_i_1_n_0 ),
        .CLR(cs_n_IBUF),
        .D(\word_cnt[9]_i_1_n_0 ),
        .Q(word_cnt[9]));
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
