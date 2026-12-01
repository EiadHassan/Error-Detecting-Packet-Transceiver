module TX_tb();
    
    localparam [10:0] HDR = 11'h7EB;
    localparam [3:0] P_HDR = 4'b1110;

    reg clk,rst_n;
    reg TX_start;
    reg [10:0] TX_data;

    //Output from DUT
    wire TX_busy_dut;
    wire [14:0] TX_link_out_dut; 

    //Output from MATLAB
    wire TX_busy_ref;
    wire  [14:0] TX_link_out_ref; 
    
    reg [3:0] error_count,correct_count; //counts

    //DUT instantiation
    TX dut (clk,rst_n,TX_start,TX_data,TX_busy_dut,TX_link_out_dut);

    //Golden refrence instantiation
    //////////MATLAB MODEL//////////////

    //Send Packet
    task send_packet(input [10:0] data , input continous);begin
        //@(negedge clk);
        TX_data  = data;
        TX_start = 1;
        //@(negedge clk);
        repeat (2) @(negedge clk);   // wait for the packet to finish
        if(~continous)
            TX_start = 0;
    end
    endtask

    //Check results
    task check_result(input [14:0] ref_TX_link_out , ref_TX_busy);begin
        //@(negedge clk);
        if(TX_link_out_dut==ref_TX_link_out && TX_busy_dut==ref_TX_busy)
            correct_count=correct_count+1;
        else begin
        $display("Error");
        $display("TX_start=%b,TX_data=%b,TX_link_out_ref=%b,TX_link_out_dut=%b,TX_busy_ref=%b,TX_busy_dut=%b",
        TX_start,TX_data,TX_link_out_ref,TX_link_out_dut,TX_busy_ref,TX_busy_dut);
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
        assert_reset();
        @(negedge clk);
        //Normal clean packet transmission
        send_packet(11'h7AB,1);
        check_result(15'h7AB4,1);
        //payload data equals header without false triggering 
        send_packet(HDR,0);
        check_result({HDR,P_HDR},1);
        @(negedge clk);
        $stop;
    end


endmodule
