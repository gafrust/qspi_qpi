`timescale 1ns / 1ps
// ============================================================
// top_qspi_test.v
// Otladochnyy top-modul dlya svyazki AT32F405 <-> XC7A35T.
// QSPI QPI 4-4-4 slave + testovyy pattern vmesto BRAM.
// ============================================================
module top_qspi_test #(
    parameter BUF_AW   = 12,               // 4096 slov = 16 KB (dlya 64 KB: BUF_AW=14)
    parameter CMD_READ = 8'hAA
)(
    input  wire        sck,                // ot AT32 (PB1)
    input  wire        cs_n,               // ot AT32 (PA2)
    inout  wire [3:0]  qd,                 // 4 linii (PB0, PA7, PA6, PA1)
    input  wire        clk_50_i, 

    output wire        led_frame_done,     // svetodiod: kadr zavershen
    output wire        led_qd_oe           // svetodiod: my vedem shinu QD
);

    // --------------------------------------------------------
    // Chtenie shinы QD (dlya nablyudeniya v ILA)
    // --------------------------------------------------------
    wire [3:0] qd_in = qd;

    // --------------------------------------------------------
    // Signaly mezhdu slave i "pamyatyu"
    // --------------------------------------------------------
    wire [BUF_AW-1:0] buf_addr;
    wire [31:0]       buf_rdata;
    wire              frame_done;
    
    wire clk_ila;
    wire clk_ila_locked;

clk_wiz_0 u_clk_wiz (
    .clk_out1 (clk_ila),          // 200 MHz
    .locked   (clk_ila_locked),
    .clk_in1  (clk_50_i),
    .reset(1'b0)
);
    

    // --------------------------------------------------------
    // TEST PATTERN vmesto BRAM:
    //   word[addr] = 32'hA5A5_0000 | addr
    // Unikal'noe slovo na kazhdyy adres - srazu vidno,
    // chto adres inkrementiruetsya i poryadok nibblov vernyy.
    // --------------------------------------------------------
    assign buf_rdata = 32'hA5A5_0000 | {{(32-BUF_AW){1'b0}}, buf_addr};

    // --------------------------------------------------------
    // Sam slave
    // --------------------------------------------------------
    qspi_slave_qpi444 #(
        .BUF_AW   (BUF_AW),
        .CMD_READ (CMD_READ)
    ) u_slave (
        .sck        (sck),
        .cs_n       (cs_n),
        .qd         (qd),
        .buf_addr   (buf_addr),
        .buf_rdata  (buf_rdata),
        .frame_done (frame_done)
    );

    // LED: vidno glazom pri probe
    assign led_frame_done = frame_done;
    assign led_qd_oe      = u_slave.qd_oe;

    // --------------------------------------------------------
    // Debug-signaly dlya avtomaticheskoy vstavki ILA cherez
    // Vivado: Set Up Debug wizard (Tools -> Set Up Debug)
    // --------------------------------------------------------
     wire [3:0]        dbg_qd_in      = qd_in;
     wire [3:0]        dbg_qd_out     = u_slave.qd_out;
     wire              dbg_qd_oe      = u_slave.qd_oe;
     wire              dbg_cs_n       = cs_n;
     wire              dbg_frame_done = frame_done;
     wire [2:0]        dbg_state      = u_slave.state;
     wire [3:0]        dbg_nib_cnt    = u_slave.nib_cnt;
     wire [3:0]        dbg_addr_nib   = u_slave.addr_nib_cnt;
     wire [2:0]        dbg_byte_cnt   = u_slave.byte_cnt;
     wire [BUF_AW-1:0] dbg_word_cnt   = u_slave.word_cnt;
     wire [BUF_AW-1:0] dbg_buf_addr   = buf_addr;
     wire [31:0]       dbg_buf_rdata  = buf_rdata;

endmodule