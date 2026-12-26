`timescale 1ns/1ps

module wrapper_tb;

    localparam [10:0] HDR    = 11'h7EB;
    localparam [14:0] HDR_CW = 15'h7EBE;

    reg         clk, rst_n;
    reg         TX_start;
    reg  [10:0] TX_data;
    wire        TX_busy;
    wire [14:0] TX_link_out;

    reg  [14:0] rx_link_in;
    wire [10:0] rx_data;
    wire        rx_valid, rx_error;

    integer pass_cnt = 0;
    integer fail_cnt = 0;

    wrapper dut (
        .clk         (clk),
        .rst_n       (rst_n),
        .TX_start    (TX_start),
        .TX_data     (TX_data),
        .TX_busy     (TX_busy),
        .TX_link_out (TX_link_out),
        .rx_link_in  (rx_link_in),
        .rx_data     (rx_data),
        .rx_valid    (rx_valid),
        .rx_error    (rx_error)
    );

    initial clk = 1'b0;
    always #2 clk = ~clk;

    task automatic check_eq(input logic cond, input string msg);
        if (cond) begin
            pass_cnt = pass_cnt + 1;
            $display("  [PASS] @%0t: %s", $time, msg);
        end else begin
            fail_cnt = fail_cnt + 1;
            $display("  [FAIL] @%0t: %s", $time, msg);
        end
    endtask

    //----------------------------------------------------------------------
    // Phase 1: Verify TX outputs against golden/tx_vectors.txt
    //----------------------------------------------------------------------
    task automatic run_tx_vectors(input string fname);
        integer fd, rc, idx;
        reg [10:0] data_in;
        reg [14:0] exp_hdr, exp_pay;
        string case_name;

        fd = $fopen(fname, "r");
        if (fd == 0) $fatal(1, "Cannot open %s", fname);

        idx = 0;
        rx_link_in = 15'h0000;

        while (!$feof(fd)) begin
            rc = $fscanf(fd, "%h %h %h\n", data_in, exp_hdr, exp_pay);
            if (rc == 3) begin
                idx = idx + 1;
                if (data_in == HDR)
                    case_name = "Payload equals header (11'h7EB)";
                else
                    case_name = "Normal clean packet";

                $display("[TX Case %0d] %s | TX_data=0x%03h", idx, case_name, data_in);

                @(negedge clk);
                TX_data  = data_in;
                TX_start = 1'b1;

                // Cycle 1: WORD_0 (Header)
                @(negedge clk);
                TX_start = 1'b0;
                check_eq(TX_busy === 1'b1 && TX_link_out === exp_hdr,
                         $sformatf("WORD_0 (HDR): TX_busy=%b (exp 1), TX_link_out=%04h (exp %04h)",
                                   TX_busy, TX_link_out, exp_hdr));

                // Cycle 2: WORD_1 (Payload)
                @(negedge clk);
                check_eq(TX_busy === 1'b1 && TX_link_out === exp_pay,
                         $sformatf("WORD_1 (PAY): TX_busy=%b (exp 1), TX_link_out=%04h (exp %04h)",
                                   TX_busy, TX_link_out, exp_pay));

                // Cycle 3: IDLE
                @(negedge clk);
                check_eq(TX_busy === 1'b0 && TX_link_out === 15'h0000,
                         $sformatf("IDLE: TX_busy=%b (exp 0), TX_link_out=%04h (exp 0000)",
                                   TX_busy, TX_link_out));
            end
        end
        $fclose(fd);
    endtask

    //----------------------------------------------------------------------
    // Phase 2: Verify RX outputs against golden/rx_vectors.txt
    // Lines 1..5 test WAIT_HDR; lines 6..10 test RX_DATA (preceded by HDR)
    //----------------------------------------------------------------------
    task automatic run_rx_vectors(input string fname);
        integer fd, rc, idx;
        reg [14:0] rx_word;
        reg [3:0]  exp_syn;
        reg        exp_err;
        reg        exp_v, exp_e;
        string     case_name;

        fd = $fopen(fname, "r");
        if (fd == 0) $fatal(1, "Cannot open %s", fname);

        idx = 0;

        while (!$feof(fd)) begin
            rc = $fscanf(fd, "%h %h %d\n", rx_word, exp_syn, exp_err);
            if (rc == 3) begin
                idx = idx + 1;

                case (idx)
                    1:  case_name = "Clean header";
                    2:  case_name = "1-bit error in header parity";
                    3:  case_name = "1-bit error in header data (non-matching HDR)";
                    4:  case_name = "2-bit errors in header parity";
                    5:  case_name = "2-bit errors in header data (non-matching HDR)";
                    6:  case_name = "Clean payload (11'h123)";
                    7:  case_name = "1-bit error in payload parity";
                    8:  case_name = "1-bit error in payload data";
                    9:  case_name = "2-bit errors in payload parity";
                    10: case_name = "2-bit errors in payload data";
                    default: case_name = "Extra RX vector";
                endcase

                $display("[RX Case %0d] %s | word=0x%04h, matlab_syn=0x%01h, matlab_err=%0d",
                         idx, case_name, rx_word, exp_syn, exp_err);

                if (idx <= 5) begin
                    @(negedge clk);
                    rx_link_in = rx_word;
                    @(negedge clk);

                    if (rx_word[14:4] == HDR) begin
                        exp_v = ~exp_err;
                        exp_e =  exp_err;
                    end else begin
                        exp_v = 1'b0;
                        exp_e = 1'b0;
                    end

                    check_eq(rx_valid === exp_v && rx_error === exp_e,
                             $sformatf("HDR check: rx_valid=%b rx_error=%b (exp %b/%b)",
                                       rx_valid, rx_error, exp_v, exp_e));

                    // Flush RX_DATA back to WAIT_HDR after a valid header
                    if (exp_v) begin
                        rx_link_in = 15'h0000;
                        @(negedge clk);
                    end
                end else begin
                    // Send clean header first so RX enters RX_DATA
                    @(negedge clk);
                    rx_link_in = HDR_CW;
                    @(negedge clk);
                    check_eq(rx_valid === 1'b1 && rx_error === 1'b0,
                             $sformatf("Pre-payload HDR (%04h): rx_valid=%b rx_error=%b (exp 1/0)",
                                       HDR_CW, rx_valid, rx_error));

                    // Drive payload vector from golden/rx_vectors.txt
                    rx_link_in = rx_word;
                    @(negedge clk);
                    exp_v = ~exp_err;
                    exp_e =  exp_err;
                    check_eq(rx_valid === exp_v && rx_error === exp_e,
                             $sformatf("Payload check: rx_valid=%b rx_error=%b (exp %b/%b)",
                                       rx_valid, rx_error, exp_v, exp_e));

                    if (exp_v) begin
                        check_eq(rx_data === rx_word[14:4],
                                 $sformatf("Payload data: rx_data=%03h (exp %03h)",
                                           rx_data, rx_word[14:4]));
                    end
                end
            end
        end
        $fclose(fd);
    endtask

    initial begin
        rst_n      = 1'b0;
        TX_start   = 1'b0;
        TX_data    = 11'h000;
        rx_link_in = 15'h0000;

        repeat (2) @(negedge clk);
        $display("=== Reset Check ===");
        check_eq(TX_busy === 1'b0 && TX_link_out === 15'h0000 &&
                 rx_valid === 1'b0 && rx_error === 1'b0 && rx_data === 11'h000,
                 $sformatf("Reset state: TX_busy=%b TX_link_out=%04h rx_valid=%b rx_error=%b rx_data=%03h",
                           TX_busy, TX_link_out, rx_valid, rx_error, rx_data));

        rst_n = 1'b1;

        $display("\n=== Phase 1: TX vs golden/tx_vectors.txt ===");
        run_tx_vectors("golden/tx_vectors.txt");

        $display("\n=== Phase 2: RX vs golden/rx_vectors.txt ===");
        run_rx_vectors("golden/rx_vectors.txt");

        $display("\n=== Phase 3: RX Payload Equals Header (No False Trigger) ===");
        $display("[RX Case 11] Payload equals header (0x7EBE after 0x7EBE)");
        @(negedge clk);
        rx_link_in = HDR_CW;
        @(negedge clk);
        check_eq(rx_valid === 1'b1 && rx_error === 1'b0,
                 $sformatf("HDR word: rx_valid=%b rx_error=%b (exp 1/0)", rx_valid, rx_error));

        rx_link_in = HDR_CW;
        @(negedge clk);
        check_eq(rx_valid === 1'b1 && rx_error === 1'b0 && rx_data === HDR,
                 $sformatf("Payload==HDR: rx_valid=%b rx_error=%b rx_data=%03h (exp 1/0/%03h)",
                           rx_valid, rx_error, rx_data, HDR));

        rx_link_in = 15'h0000;
        @(negedge clk);
        check_eq(rx_valid === 1'b0 && rx_error === 1'b0,
                 $sformatf("Post-packet IDLE (no false trigger): rx_valid=%b rx_error=%b (exp 0/0)",
                           rx_valid, rx_error));

        $display("\n-----------------------------------------");
        $display("checks passed: %0d   failed: %0d", pass_cnt, fail_cnt);
        if (fail_cnt == 0) $display("ALL TESTS PASSED");
        else               $display("SOME TESTS FAILED");
        $finish;
    end

endmodule
