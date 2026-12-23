`timescale 1ns / 1ps
// ============================================================
// qspi_slave_qpi444.v
// QPI 4-4-4 slave: komanda 0xAA + 24-bit adres + chtenie 64KB
// Rezhim 0 (CPOL=0, CPHA=0).
// Poryadok: MSB nibble pervyy, vnutri nibbla QD[3] = MSB.
// ============================================================
module qspi_slave_qpi444 #(
    parameter BUF_AW   = 12,            //2^12 slov = 4KB   // 2^14 slov = 64 KB
    parameter CMD_READ = 8'hAA
)(
    input  wire        sck,
    (* DONT_TOUCH = "yes" *)  (* IOB = "TRUE" *)input  wire        cs_n,
    (* DONT_TOUCH = "yes" *)  (* IOB = "TRUE" *)inout  wire [3:0]  qd,

    (* DONT_TOUCH = "yes" *) output wire [BUF_AW-1:0] buf_addr,
    (* DONT_TOUCH = "yes" *) input  wire [31:0]       buf_rdata,

    (* DONT_TOUCH = "yes" *) output reg         frame_done
);

    localparam NUM_WORDS = (1 << BUF_AW);

    // trekhsostoyanoe upravlenie QD
   (* DONT_TOUCH = "yes" *) reg  [3:0] qd_out;
   (* DONT_TOUCH = "yes" *) reg        qd_oe;
    assign qd = qd_oe ? qd_out : 4'bzzzz;

    // sostoyaniya FSM
    localparam S_IDLE = 3'd0,
               S_CMD  = 3'd1,
               S_ADDR = 3'd2,
               S_DATA = 3'd3,
               S_DONE = 3'd4;

   (* DONT_TOUCH = "yes" *) reg [2:0]  state;
   (* DONT_TOUCH = "yes" *) reg [3:0]  nib_cnt;
   (* DONT_TOUCH = "yes" *) reg [3:0]  addr_nib_cnt;
   (* DONT_TOUCH = "yes" *) reg [7:0]  cmd_shift;
   (* DONT_TOUCH = "yes" *) reg [23:0] addr_shift;
   (* DONT_TOUCH = "yes" *) reg [BUF_AW-1:0] word_cnt;
   (* DONT_TOUCH = "yes" *) reg [2:0]  byte_cnt;                   // 0..7 nibbly vnutri 32-bit slova

    // --------------------------------------------------------
    // FSM i schetchiki: tolko po perednemu frontu SCK
    // --------------------------------------------------------
    always @(posedge sck or posedge cs_n) begin
        if (cs_n) begin
            state        <= S_IDLE;
            nib_cnt      <= 4'd0;
            addr_nib_cnt <= 4'd0;
            cmd_shift    <= 8'd0;
            addr_shift   <= 24'd0;
            word_cnt     <= {BUF_AW{1'b0}};
            byte_cnt     <= 3'd0;
            frame_done   <= 1'b0;
        end else begin
            case (state)
                S_IDLE: begin
                    state        <= S_CMD;
                    nib_cnt      <= 4'd1;
                    cmd_shift    <= {4'b0000, qd};
                    frame_done   <= 1'b0;
                end

                S_CMD: begin
                    cmd_shift <= {cmd_shift[3:0], qd};
                    if (nib_cnt == 4'd1) begin
                        nib_cnt <= 4'd0;
                        if ({cmd_shift[3:0], qd} == CMD_READ) begin
                            state        <= S_ADDR;
                            addr_shift   <= 24'd0;
                            addr_nib_cnt <= 4'd0;
                        end else begin
                            state <= S_DONE;
                        end
                    end else begin
                        nib_cnt <= nib_cnt + 4'd1;
                    end
                end

                S_ADDR: begin
                    addr_shift <= {addr_shift[19:0], qd};
                    if (addr_nib_cnt == 4'd5) begin
                        addr_nib_cnt <= 4'd0;
                        state        <= S_DATA;
                        word_cnt     <= {BUF_AW{1'b0}};
                        byte_cnt     <= 3'd0;
                    end else begin
                        addr_nib_cnt <= addr_nib_cnt + 4'd1;
                    end
                end

                S_DATA: begin
                    if (byte_cnt == 3'd7) begin
                        byte_cnt <= 3'd0;
                        if (word_cnt == NUM_WORDS - 1) begin
                            state      <= S_DONE;
                            frame_done <= 1'b1;
                        end else begin
                            word_cnt <= word_cnt + 1'b1;
                        end
                    end else begin
                        byte_cnt <= byte_cnt + 3'd1;
                    end
                end

                S_DONE: begin
                    // zhdyom podnyatiya CS
                end

                default: state <= S_IDLE;
            endcase
        end
    end

    // --------------------------------------------------------
    // Vyvod QD: tolko po zadnemu frontu SCK
    // --------------------------------------------------------
    always @(negedge sck or posedge cs_n) begin
        if (cs_n) begin
            qd_oe  <= 1'b0;
            qd_out <= 4'h0;
        end else if (state == S_DATA) begin
            qd_oe <= 1'b1;
            // MSB nibble pervyy: byte0 = [7:0], dalee byte1 = [15:8], i.t.d.
            case (byte_cnt)
                3'd0: qd_out <= buf_rdata[7:4];
                3'd1: qd_out <= buf_rdata[3:0];
                3'd2: qd_out <= buf_rdata[15:12];
                3'd3: qd_out <= buf_rdata[11:8];
                3'd4: qd_out <= buf_rdata[23:20];
                3'd5: qd_out <= buf_rdata[19:16];
                3'd6: qd_out <= buf_rdata[31:28];
                3'd7: qd_out <= buf_rdata[27:24];
                default: qd_out <= 4'h0;
            endcase
        end else begin
            qd_oe  <= 1'b0;
            qd_out <= 4'h0;
        end
    end

    // --------------------------------------------------------
    // Adres BRAM: nomer slova = (baytovyy adres >> 2) + word_cnt
    // --------------------------------------------------------
    assign buf_addr = addr_shift[BUF_AW+1:2] + word_cnt;

endmodule










// `timescale 1ns / 1ps
// // ============================================================
// // qspi_slave_qpi444.v
// // QPI 4-4-4 slave: komanda 0xAA + 24-bit adres + chtenie 64KB
// // Rezhim 0 (CPOL=0, CPHA=0). Mladshiy bit kazhdogo nibbla eto QD[0].
// // ============================================================
// module qspi_slave_qpi444 #(
//     parameter BUF_AW = 14,                 // 2^14 = 16384 slov = 64 KB
//     parameter CMD_READ = 8'hAA
// )(
//     input  wire        sck,                // taktovaya chastota QSPI ot MK
//     input  wire        cs_n,               // vybor mikroshemy (aktivnyy nizkiy uroven)
//     inout  wire [3:0]  qd,                 // 4 linii dannykh (dvu-napravlennye)

//     // interfeys chteniya BRAM (prostoy dvuh-portovyy: 32-bit slova)
//     output wire [BUF_AW-1:0] buf_addr,
//     input  wire [31:0]       buf_rdata,

//     // otladka / status (ne obyazatelno)
//     output reg         frame_done
// );

//     // --------------------------------------------------------
//     // trekhsostoyanoe upravlenie liniyami QD
//     // --------------------------------------------------------
//     reg  [3:0] qd_out;
//     reg        qd_oe;                      // 1 = upravlyaem QD, 0 = Hi-Z (vysokiy impedans)
//     assign qd = qd_oe ? qd_out : 4'bzzzz;

//     // --------------------------------------------------------
//     // sostoyaniya konechnogo avtomata (FSM)
//     // --------------------------------------------------------
//     localparam S_IDLE = 3'd0,
//                S_CMD  = 3'd1,
//                S_ADDR = 3'd2,
//                S_DATA = 3'd3,
//                S_DONE = 3'd4;

//     reg [2:0] state;
//     reg [3:0] nib_cnt;                     // schetchik nibblov vnutri bayta
//     reg [7:0] cmd_shift;
//     reg [23:0] addr_shift;
//     reg [13:0] word_cnt;                   // 0..16383 slov (64 KB / 4)
//     reg [7:0] byte_cnt;                    // 0..7 (nibbly vnutri 32-bit slova)
//     reg [31:0] data_shift;

//     // --------------------------------------------------------
//     // Vyborka QD po perednemu frontu SCK (faza komandy/adresa)
//     // --------------------------------------------------------
//     always @(posedge sck or posedge cs_n) begin
//         if (cs_n) begin
//             state     <= S_IDLE;
//             nib_cnt   <= 4'd0;
//             cmd_shift <= 8'd0;
//             addr_shift<= 24'd0;
//             qd_oe     <= 1'b0;
//             frame_done<= 1'b0;
//         end else begin
//             case (state)
//                 S_IDLE: begin
//                     // Pervyy peredniy front posle padeniya CS: nachalo komandy
//                     state     <= S_CMD;
//                     nib_cnt   <= 4'd1;
//                     cmd_shift <= {4'b0000, qd};
//                     qd_oe     <= 1'b0;
//                 end

//                 S_CMD: begin
//                     cmd_shift <= {cmd_shift[3:0], qd};
//                     if (nib_cnt == 4'd1) begin
//                         // 2 nibbla = 1 bayt
//                         nib_cnt <= 4'd0;
//                         if ({cmd_shift[3:0], qd} == CMD_READ) begin
//                             state <= S_ADDR;
//                             addr_shift <= 24'd0;
//                         end else begin
//                             state <= S_DONE;   // neizvestnaya komanda
//                         end
//                     end else begin
//                         nib_cnt <= nib_cnt + 1;
//                     end
//                 end

//                 S_ADDR: begin
//                     addr_shift <= {addr_shift[19:0], qd};
//                     if (nib_cnt == 4'd1) begin
//                         nib_cnt <= 4'd0;
//                         if (addr_shift[19:0] == 20'h0 && /* polnye 6 nibblov prinyaty */ 1'b1) begin
//                             // konec adresa opredelyaem po schetchiku nibblov nizhe
//                         end
//                     end else begin
//                         nib_cnt <= nib_cnt + 1;
//                     end
//                 end

//                 default: ;
//             endcase
//         end
//     end

//     // --------------------------------------------------------
//     // Otdelnyy schetchik nibblov adresa (tak ponyatnee, chem smeshivat)
//     // --------------------------------------------------------
//     reg [3:0] addr_nib_cnt;
//     always @(posedge sck or posedge cs_n) begin
//         if (cs_n) begin
//             addr_nib_cnt <= 4'd0;
//         end else if (state == S_ADDR) begin
//             if (addr_nib_cnt == 4'd5) begin
//                 addr_nib_cnt <= 4'd0;
//                 // posle 6 nibblov (24 bita) -> faza dannykh
//                 state     <= S_DATA;
//                 word_cnt  <= 14'd0;
//                 byte_cnt  <= 8'd0;
//                 qd_oe     <= 1'b0;     // budet upravlyatsya po zadanemu frontu (negedge)
//             end else begin
//                 addr_nib_cnt <= addr_nib_cnt + 1;
//             end
//         end
//     end

//     // --------------------------------------------------------
//     // Vyvod dannykh po zadnemu frontu SCK (chtoby MK vybiral stabilnye)
//     // --------------------------------------------------------
//     always @(negedge sck or posedge cs_n) begin
//         if (cs_n) begin
//             qd_oe      <= 1'b0;
//             qd_out     <= 4'h0;
//             byte_cnt   <= 8'd0;
//             word_cnt   <= 14'd0;
//         end else if (state == S_DATA) begin
//             qd_oe <= 1'b1;
//             case (byte_cnt)
//                 8'd0: qd_out <= data_shift[3:0];
//                 8'd1: qd_out <= data_shift[7:4];
//                 8'd2: qd_out <= data_shift[11:8];
//                 8'd3: qd_out <= data_shift[15:12];
//                 8'd4: qd_out <= data_shift[19:16];
//                 8'd5: qd_out <= data_shift[23:20];
//                 8'd6: qd_out <= data_shift[27:24];
//                 8'd7: qd_out <= data_shift[31:28];
//                 default: qd_out <= 4'h0;
//             endcase

//             if (byte_cnt == 8'd7) begin
//                 byte_cnt  <= 8'd0;
//                 word_cnt  <= word_cnt + 1;
//                 // Chtenie sleduyushchego slova: zdes chtenie BRAM kombinationnoe;
//                 // dlya sinhronnoy BRAM dobavte prefetch za 1 takt.
//                 if (word_cnt == (1 << BUF_AW) - 1) begin
//                     // poslednee slovo peredano -> prekratit upravlenie posle etogo nibbla
//                     qd_oe <= 1'b0;
//                     state <= S_DONE;
//                     frame_done <= 1'b1;
//                 end
//             end else begin
//                 byte_cnt <= byte_cnt + 1;
//             end
//         end
//     end

//     // --------------------------------------------------------
//     // chtenie BRAM
//     // --------------------------------------------------------
//     // adres slova = (addr_shift[23:0] >> 2) + word_cnt [slovami]
//     // Dlya bufera 64 KB, nachinayushchegosya s baytovogo adresa 0:
//     assign buf_addr = addr_shift[BUF_AW+1:2] + word_cnt;

//     // Dlya sinhronnoy BRAM (zaderzhka 1 takt), zaregistrirovat dannye:
//     // always @(posedge sck) data_shift <= buf_rdata;
//     // i sootvetstvenno skorrektirovat fazu byte_cnt/word_cnt.
//     // Zdes predpolagaem kombinationnyy buf_rdata dlya prostoty; zamenite na
//     // nebolshoy prefetch-payplayn, esli ispolzuete Block RAM.

// endmodule