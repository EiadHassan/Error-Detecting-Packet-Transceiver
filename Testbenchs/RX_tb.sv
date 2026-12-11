`timescale 1ns/1ps

module rx_tb;

    reg         clk, rst_n;
    reg  [14:0] rx_link_in;
    wire [10:0] rx_data;
    wire        rx_valid, rx_error;

    integer pass_cnt, fail_cnt;

    localparam [10:0] HDR = 11'h7EB;

    rx dut (
        .clk        (clk),
        .rst_n      (rst_n),
        .rx_link_in (rx_link_in),
        .rx_data    (rx_data),
        .rx_valid   (rx_valid),
        .rx_error   (rx_error)
    );

    //  clock 
    initial clk = 1'b0;
    always #5 clk = ~clk;

    //  reference encoder (spec equations) 
    function [14:0] enc;
        input [10:0] d;
        begin
            enc = { d,
                    d[0]^d[1]^d[2]^d[4]^d[6]^d[7]^d[10],  
                    d[2]^d[3]^d[4]^d[5]^d[7]^d[9]^d[10],   
                    d[1]^d[2]^d[3]^d[4]^d[6]^d[8]^d[9],    
                    d[0]^d[1]^d[2]^d[3]^d[5]^d[7]^d[8] };  
        end
    endfunction

    //  checkers 
    task chk_out;
        input exp_v, exp_e;
        begin
            if (rx_valid === exp_v && rx_error === exp_e)
                pass_cnt = pass_cnt + 1;
            else begin
                fail_cnt = fail_cnt + 1;
                $display("  FAIL @%0t: word=%h  exp valid/error=%b/%b  got %b/%b",
                         $time, rx_link_in, exp_v, exp_e, rx_valid, rx_error);
            end
        end
    endtask

    task chk_data;
        input [10:0] exp_d;
        begin
            if (rx_data === exp_d)
                pass_cnt = pass_cnt + 1;
            else begin
                fail_cnt = fail_cnt + 1;
                $display("  FAIL @%0t: rx_data exp %h got %h", $time, exp_d, rx_data);
            end
        end
    endtask

  // driving the input data to the DUT
    task send;
        input [14:0] w;
        input        exp_v, exp_e;
        begin
            rx_link_in = w;
            @(negedge clk);
            chk_out(exp_v, exp_e);
        end
    endtask

    //tests
    initial begin
        pass_cnt = 0;  fail_cnt = 0;
        rst_n = 1'b0;  rx_link_in = 15'h0000;
        #23 rst_n = 1'b1;                    
        @(negedge clk);                      

        // T1: reset
        $display("T1: reset");
        chk_out(0, 0);
        chk_data(11'h000);
        send(enc(HDR),      1, 0);
        send(enc(11'h3C1),  1, 0);
        chk_data(11'h3C1);                   
        send(enc(HDR),      1, 0);           
        rst_n = 1'b0;                        
        @(negedge clk);                      
        chk_out(0, 0);
        chk_data(11'h000);                   
        rst_n = 1'b1;
        send(enc(11'h123), 0, 0);            

        // T2: idle line 
        $display("T2: idle");
        repeat (2) send(15'h0000, 0, 0);

        // T3:clean packet
        $display("T3: full clean packet");
        send(enc(HDR),      1, 0);           
        send(enc(11'h2A5),  1, 0);           
        chk_data(11'h2A5);
        send(15'h0000,      0, 0);

        // T4: header does not match
        $display("T4: header not matching");
        send(enc(11'h555),         0, 0);    
        send(enc(HDR) ^ 15'h0010,  0, 0);    
        send(15'h0001,             0, 0);    
        send(enc(11'h123),         0, 0);    

        // T5: header match, 1-bit parity error
        $display("T5: header, 1-bit parity error");
        send(enc(HDR) ^ 15'h0001, 0, 1);
        send(enc(11'h123),        0, 0);     

        // T6: header match, 2-bit parity error
        $display("T6: header, 2-bit parity error");
        send(enc(HDR) ^ 15'h0003, 0, 1);
        send(15'h0000,            0, 0);

        // T7: good header, payload with a 1-bit error
        $display("T7: payload, 1-bit error");
        send(enc(HDR),                 1, 0);
        send(enc(11'h123) ^ 15'h0040,  0, 1);    
        chk_data(11'h2A5);                       
        send(enc(HDR),                 1, 0);
        send(enc(11'h123) ^ 15'h0004,  0, 1);    

        // T8: good header, payload with 2-bit errors
        $display("T8: payload, 2-bit errors");
        send(enc(HDR),                 1, 0);
        send(enc(11'h123) ^ 15'h0880,  0, 1);

        // T9: payload equals header (no false trigger)
        $display("T9: payload equals header");
        send(enc(HDR), 1, 0);
        send(enc(HDR), 1, 0);               
        chk_data(HDR);
        send(15'h0000, 0, 0);                

        // T10: back-to-back packets, no idle between them
        $display("T10: back-to-back packets");
        send(enc(HDR),      1, 0);
        send(enc(11'h111),  1, 0);  chk_data(11'h111);
        send(enc(HDR),      1, 0);
        send(enc(11'h222),  1, 0);  chk_data(11'h222);

        send(15'h0000, 0, 0);
        repeat (2) @(negedge clk);

        $display("-----------------------------------------");
        $display("checks passed: %0d   failed: %0d", pass_cnt, fail_cnt);
        if (fail_cnt == 0) $display("ALL TESTS PASSED");
        else               $display("SOME TESTS FAILED");
        $finish;
    end

endmodule