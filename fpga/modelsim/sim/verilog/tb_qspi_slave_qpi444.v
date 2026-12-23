`timescale 1ns / 1ps
// ============================================================
// tb_qspi_slave_qpi444.v
// Testbench dlya qspi_slave_qpi444 (QPI 4-4-4, Mode 0)
// ============================================================
module tb_qspi_slave_qpi444;

    parameter BUF_AW   = 12;             //4096 bait   // 4 slova = 16 bait (bystro)
    parameter CMD_READ = 8'hAA;

    localparam NUM_WORDS   = (1 << BUF_AW);
    localparam NUM_NIBBLES = NUM_WORDS * 8;

    reg         sck;
    reg         cs_n;
    reg  [3:0]  qd_tb_out;
    reg         qd_tb_oe;
    wire [3:0]  qd;

    wire [BUF_AW-1:0] buf_addr;
    wire [31:0]       buf_rdata;
    wire              frame_done;

    assign qd = qd_tb_oe ? qd_tb_out : 4'bzzzz;

    // model bufera: 4 slova s testovym patternom
    reg [31:0] mem [0:NUM_WORDS-1];
    integer k;
    initial begin
        for (k = 0; k < NUM_WORDS; k = k + 1)
            mem[k] = 32'h11223344 + k;     // unikalnoe slovo
    end
    assign buf_rdata = mem[buf_addr];

    qspi_slave_qpi444 #(
        .BUF_AW  (BUF_AW),
        .CMD_READ(CMD_READ)
    ) dut (
        .sck       (sck),
        .cs_n      (cs_n),
        .qd        (qd),
        .buf_addr  (buf_addr),
        .buf_rdata (buf_rdata),
        .frame_done(frame_done)
    );

    localparam T_HALF = 25;                // period SCK = 50 ns -> 20 MHz
    localparam T_SU   = 10;
    localparam T_HD   = 15;

    // otpravka odnogo nibbla ot MCU k DUT
    task send_nibble(input [3:0] nib);
        begin
            qd_tb_oe  = 1'b1;
            qd_tb_out = nib;
            #(T_SU);
            sck = 1'b1;                    // DUT vybiraet nibbl
            #(T_HALF);
            sck = 1'b0;
            #(T_HD);
        end
    endtask

    // priem odnogo nibbla ot DUT
    task read_nibble(output [3:0] nib);
        begin
            #(T_SU);
            sck = 1'b1;                    // MCU vybiraet nibbl
            #1;
            nib = qd;
            #(T_HALF);
            sck = 1'b0;                    // DUT vystavlyaet sleduyushchiy nibbl
            #(T_HD);
        end
    endtask

    task send_byte(input [7:0] b);
        begin
            send_nibble(b[7:4]);
            send_nibble(b[3:0]);
        end
    endtask

    task send_addr24(input [23:0] a);
        begin
            send_nibble(a[23:20]);
            send_nibble(a[19:16]);
            send_nibble(a[15:12]);
            send_nibble(a[11:8]);
            send_nibble(a[7:4]);
            send_nibble(a[3:0]);
        end
    endtask

    integer i;
    integer err_cnt;
    reg [3:0]  rx_nib;
    reg [31:0] rx_word;
    reg [31:0] exp_word;
    integer    word_idx;

    initial begin
        sck       = 1'b0;
        cs_n      = 1'b1;
        qd_tb_out = 4'h0;
        qd_tb_oe  = 1'b0;
        err_cnt   = 0;

        $display("TEST START: BUF_AW=%0d, NUM_WORDS=%0d, NUM_NIBBLES=%0d",
                 BUF_AW, NUM_WORDS, NUM_NIBBLES);

        #100;

        // ----------------------------------------------------
        // TEST 1: validnaya komanda 0xAA, adres 0x000000
        // ----------------------------------------------------
        $display("TEST 1: validnaya komanda 0xAA + adres 0x000000");
        cs_n = 1'b0;
        #(T_SU);

        send_byte(CMD_READ);
        send_addr24(24'h000000);

        qd_tb_oe = 1'b0;
        #(T_HD);

        for (i = 0; i < NUM_NIBBLES; i = i + 1) begin
            read_nibble(rx_nib);

            word_idx = i / 8;
            // sobiraem slovo po nibblyam v poryadke MSB-first po baytam
            case (i % 8)
                0: rx_word[7:4]   = rx_nib;
                1: rx_word[3:0]   = rx_nib;
                2: rx_word[15:12] = rx_nib;
                3: rx_word[11:8]  = rx_nib;
                4: rx_word[23:20] = rx_nib;
                5: rx_word[19:16] = rx_nib;
                6: rx_word[31:28] = rx_nib;
                7: rx_word[27:24] = rx_nib;
            endcase

            if ((i % 8) == 7) begin
                exp_word = mem[word_idx];
                if (rx_word !== exp_word) begin
                    $display("  ERROR word %0d: rx=%h, exp=%h",
                             word_idx, rx_word, exp_word);
                    err_cnt = err_cnt + 1;
                end else begin
                    $display("  OK word %0d: %h", word_idx, rx_word);
                end
            end
        end

        #10;
        if (frame_done !== 1'b1) begin
            $display("ERROR: frame_done ne ustanovlen");
            err_cnt = err_cnt + 1;
        end else begin
            $display("OK: frame_done = 1");
        end

        cs_n = 1'b1;
        #100;

        // ----------------------------------------------------
        // TEST 2: neizvestnaya komanda 0x55
        // ----------------------------------------------------
        $display("TEST 2: nevalidnaya komanda 0x55");
        cs_n = 1'b0;
        #(T_SU);
        send_byte(8'h55);
        qd_tb_oe = 1'b0;
        #(T_SU);

        if (qd !== 4'bzzzz) begin
            $display("ERROR: DUT upravlyaet shinoy pri neizvestnoy komande, qd=%h", qd);
            err_cnt = err_cnt + 1;
        end else begin
            $display("OK: shina QD v Hi-Z pri neizvestnoy komande");
        end

        cs_n = 1'b1;
        #100;

        if (err_cnt == 0)
            $display("TEST PASSED");
        else
            $display("TEST FAILED: err_cnt=%0d", err_cnt);

        $finish;
    end

endmodule





// `timescale 1ns / 1ps
// // ============================================================
// // tb_qspi_slave_qpi444.v
// // Testbench dlya proverki modulya qspi_slave_qpi444
// // ============================================================
// module tb_qspi_slave_qpi444;

//     // parametry testa:
//     // BUF_AW = 2 -> 4 slova = 16 bayt (bystryy progon)
//     // BUF_AW = 14 -> 16384 slova = 64 KB (polnyy progon)
//     parameter BUF_AW   = 2;
//     parameter CMD_READ = 8'hAA;

//     localparam NUM_WORDS   = (1 << BUF_AW);
//     localparam NUM_NIBBLES = NUM_WORDS * 8; // 32 bita = 8 nibblov na slovo

//     // signaly testbencha
//     reg         sck;
//     reg         cs_n;
//     reg  [3:0]  qd_tb_out;
//     reg         qd_tb_oe;
//     wire [3:0]  qd;

//     wire [BUF_AW-1:0] buf_addr;
//     wire [31:0]       buf_rdata;
//     wire              frame_done;

//     // trekhsostoyanoe upravlenie shinoy QD so storony testbencha
//     assign qd = qd_tb_oe ? qd_tb_out : 4'bzzzz;

//     // model pamyati s kombinationnym chteniem
//     // formiruem testovyy pattern: 0xA5A5_0000 + nomer slova
//     assign buf_rdata = {16'hA5A5, 14'h0, buf_addr};

//     // ekzemplyar ispytuemogo modulya (DUT)
//     qspi_slave_qpi444 #(
//         .BUF_AW  (BUF_AW),
//         .CMD_READ(CMD_READ)
//     ) dut (
//         .sck       (sck),
//         .cs_n      (cs_n),
//         .qd        (qd),
//         .buf_addr  (buf_addr),
//         .buf_rdata (buf_rdata),
//         .frame_done(frame_done)
//     );

//     // vremennye parametry (period SCK = 50 ns -> 20 MHz)
//     localparam T_HALF = 25;
//     localparam T_SU   = 10;
//     localparam T_HD   = 15;

//     // --- zadacha otpravki odnogo nibbla ot MCU k DUT ---
//     task send_nibble(input [3:0] nib);
//         begin
//             qd_tb_oe  = 1'b1;
//             qd_tb_out = nib;
//             #(T_SU);
//             sck = 1'b1;      // peredniy front: DUT vybiraet nibbl
//             #(T_HALF);
//             sck = 1'b0;      // zadniy front
//             #(T_HD);
//         end
//     endtask

//     // --- zadacha priema odnogo nibbla ot DUT ---
//     task read_nibble(output [3:0] nib);
//         begin
//             #(T_SU);
//             sck = 1'b1;      // peredniy front: MCU vybiraet nibbl
//             #1;
//             nib = qd;
//             #(T_HALF);
//             sck = 1'b0;      // zadniy front: DUT vystavlyaet sleduyushchiy nibbl
//             #(T_HD);
//         end
//     endtask

//     // --- zadacha otpravki bayta (2 nibbla, starshiy nibbl pervyy) ---
//     task send_byte(input [7:0] b);
//         begin
//             send_nibble(b[7:4]);
//             send_nibble(b[3:0]);
//         end
//     endtask

//     // --- zadacha otpravki 24-bit adresa (6 nibblov) ---
//     task send_addr24(input [23:0] a);
//         begin
//             send_nibble(a[23:20]);
//             send_nibble(a[19:16]);
//             send_nibble(a[15:12]);
//             send_nibble(a[11:8]);
//             send_nibble(a[7:4]);
//             send_nibble(a[3:0]);
//         end
//     endtask

//     // peremennye dlya proverok v initial
//     integer i;
//     integer err_cnt;
//     reg [3:0] rx_nib;
//     reg [BUF_AW-1:0] prev_addr;

//     initial begin
//         // inicializaciya signalov
//         sck       = 1'b0;
//         cs_n      = 1'b1;
//         qd_tb_out = 4'h0;
//         qd_tb_oe  = 1'b0;
//         err_cnt   = 0;

//         $display("TEST START: BUF_AW=%0d, NUM_WORDS=%0d, NUM_NIBBLES=%0d",
//                  BUF_AW, NUM_WORDS, NUM_NIBBLES);

//         #100;

//         // ----------------------------------------------------
//         // TEST 1: validnaya komanda chteniya 0xAA
//         // adres = 0x000000
//         // ----------------------------------------------------
//         $display("TEST 1: validnaya komanda 0xAA + adres 0x000000");
//         cs_n = 1'b0;
//         #(T_SU);

//         send_byte(CMD_READ);
//         send_addr24(24'h000000);

//         // otpuskaem shinu QD, chtoby DUT mog vyvodit dannye
//         qd_tb_oe = 1'b0;
//         #(T_HD);

//         prev_addr = {BUF_AW{1'b0}};

//         // chitaem NUM_NIBBLES nibblov
//         for (i = 0; i < NUM_NIBBLES; i = i + 1) begin
//             read_nibble(rx_nib);

//             // vyvodim informaciyu dlya otladki
//             if ((i % 8) == 0) begin
//                 $display("  nib %0d: qd=%h (bus_driven=%0b), buf_addr=%h",
//                          i, rx_nib, (qd !== 4'bzzzz), buf_addr);
//             end

//             // proverka: posle poslednego nibbla DUT dolzhen osvobodit shinu
//             // (esli DUT ne ispravlen, posledniy nibbl mozhet byt z)
//             if ((i == NUM_NIBBLES - 1) && (qd === 4'bzzzz)) begin
//                 $display("  INFO: posledniy nibbl na shine = zzzz");
//             end

//             // proverka inkrementa buf_addr na granicah slov
//             if (((i % 8) == 7) && (i != NUM_NIBBLES - 1)) begin
//                 // posle poslednego nibbla slova word_cnt uvelichivaetsya
//                 #1;
//                 if (buf_addr === prev_addr) begin
//                     $display("  ERROR: buf_addr ne izmenilsya posle slova %0d", i/8);
//                     err_cnt = err_cnt + 1;
//                 end
//                 prev_addr = buf_addr;
//             end
//         end

//         #10;
//         if (frame_done !== 1'b1) begin
//             $display("ERROR: frame_done ne ustanovlen posle peredachi");
//             err_cnt = err_cnt + 1;
//         end else begin
//             $display("OK: frame_done = 1");
//         end

//         // podnimaem CS, zavershaem kadr
//         cs_n = 1'b1;
//         #100;

//         // ----------------------------------------------------
//         // TEST 2: neizvestnaya komanda 0x55
//         // DUT dolzhen pereyti v S_DONE i ne upravlyat shinoy
//         // ----------------------------------------------------
//         $display("TEST 2: nevalidnaya komanda 0x55");
//         cs_n = 1'b0;
//         #(T_SU);

//         send_byte(8'h55);

//         qd_tb_oe = 1'b0;
//         #(T_SU);

//         if (qd !== 4'bzzzz) begin
//             $display("ERROR: DUT upravlyaet shinoy pri neizvestnoy komande, qd=%h", qd);
//             err_cnt = err_cnt + 1;
//         end else begin
//             $display("OK: shina QD v Hi-Z pri neizvestnoy komande");
//         end

//         cs_n = 1'b1;
//         #100;

//         // ----------------------------------------------------
//         // itog
//         // ----------------------------------------------------
//         if (err_cnt == 0) begin
//             $display("TEST PASSED");
//         end else begin
//             $display("TEST FAILED: err_cnt=%0d", err_cnt);
//         end

//         $finish;
//     end

// endmodule