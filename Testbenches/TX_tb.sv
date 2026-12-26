module TX_tb();

    // Golden vectors written by golden/hamming_golden.m (run it before simulating).
    // Each line (hex): payload  expected_header_codeword  expected_payload_codeword
    parameter  VEC_FILE = "golden/tx_vectors.txt";
    localparam MAX_VEC  = 256;

    reg clk,rst_n;
    reg TX_start;
    reg [10:0] TX_data;

    //Output from DUT
    wire TX_busy_dut;
    wire [14:0] TX_link_out_dut;

    integer error_count,correct_count; //counts

    //Golden reference (loaded from the MATLAB output file)
    reg [10:0] vec_data   [0:MAX_VEC-1];
    reg [14:0] vec_hdr_cw [0:MAX_VEC-1];
    reg [14:0] vec_pay_cw [0:MAX_VEC-1];
    integer num_vec, fd, i;

    //DUT instantiation
    TX dut (clk,rst_n,TX_start,TX_data,TX_busy_dut,TX_link_out_dut);

    //Load MATLAB golden vectors
    task load_vectors();begin
        num_vec = 0;
        fd = $fopen(VEC_FILE,"r");
        if(fd==0) begin
            $display("ERROR: cannot open %s (run golden/hamming_golden.m first, and simulate from the repo root)",VEC_FILE);
            $finish;
        end
        while(num_vec < MAX_VEC &&
              $fscanf(fd,"%h %h %h\n",vec_data[num_vec],vec_hdr_cw[num_vec],vec_pay_cw[num_vec])==3)
            num_vec = num_vec + 1;
        $fclose(fd);
        if(num_vec==0) begin
            $display("ERROR: no vectors found in %s",VEC_FILE);
            $finish;
        end
        $display("Loaded %0d TX vectors from %s",num_vec,VEC_FILE);
    end
    endtask

    //Send Packet: header word, then payload word. Both are checked.
    task send_packet(input [10:0] data , input [14:0] exp_hdr , input [14:0] exp_pay , input continous);begin
        TX_data  = data;
        TX_start = 1;
        @(negedge clk);                 // TX is in WORD_0 -> header
        check_result(exp_hdr,1);
        @(negedge clk);                 // TX is in WORD_1 -> payload
        check_result(exp_pay,1);
        if(~continous)
            TX_start = 0;
    end
    endtask

    //Check results
    task check_result(input [14:0] exp_link , input exp_busy);begin
        if(TX_link_out_dut==exp_link && TX_busy_dut==exp_busy)
            correct_count=correct_count+1;
        else begin
            $display("Error @ %0t",$time);
            $display("TX_start=%b,TX_data=%h,TX_link_out_ref=%h,TX_link_out_dut=%h,TX_busy_ref=%b,TX_busy_dut=%b",
            TX_start,TX_data,exp_link,TX_link_out_dut,exp_busy,TX_busy_dut);
            error_count=error_count+1;
        end
    end
    endtask

    //Control reset
    task assert_reset();begin
        rst_n=0;
        @(negedge clk);
        check_result(0,0);
        rst_n=1;
    end
    endtask

    //clock generation
    initial begin
        clk=0;
        forever
            #1 clk=~clk;
    end

    //test patterns
    initial begin
        error_count=0;
        correct_count=0;
        TX_start=0;
        TX_data=0;
        load_vectors();
        assert_reset();
        @(negedge clk);
        //All packets back-to-back (TX_start held); the last one releases TX_start
        for(i=0;i<num_vec;i=i+1)
            send_packet(vec_data[i],vec_hdr_cw[i],vec_pay_cw[i],(i!=num_vec-1));
        //TX must return to IDLE after the last packet
        @(negedge clk);
        check_result(15'h0000,0);
        $display("TX test done: %0d checks passed, %0d failed",correct_count,error_count);
        $stop;
    end

endmodule
