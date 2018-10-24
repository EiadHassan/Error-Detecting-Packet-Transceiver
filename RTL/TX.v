module TX(clk,rst_n,TX_start,TX_data,TX_busy,TX_link_out);
    
    localparam IDLE=2'b00,WORD_0=2'b01,WORD_1=2'b11;
    localparam [10:0] HDR = 11'h7EB;
    localparam [3:0] P_HDR = 4'b1110;

    input clk,rst_n;
    input TX_start;
    input [10:0] TX_data;

    output reg TX_busy;
    output reg [14:0] TX_link_out;

    reg [1:0] ns,cs;
    reg [10:0] TX_data_reg;  

    // Parity Gnerator
    function [3:0] parity;
        input [10:0] d;
        begin
            parity[3] = d[0] ^ d[1] ^ d[2] ^ d[4] ^ d[6] ^ d[7] ^ d[10];
            parity[2] = d[2] ^ d[3] ^ d[4] ^ d[5] ^ d[7] ^ d[9] ^ d[10];
            parity[1] = d[1] ^ d[2] ^ d[3] ^ d[4] ^ d[6] ^ d[8] ^ d[9];
            parity[0] = d[0] ^ d[1] ^ d[2] ^ d[3] ^ d[5] ^ d[7] ^ d[8];
        end
    endfunction

    always @(posedge clk) begin
        if(~rst_n) begin           //active-low sync reset       
            cs <= IDLE;
            TX_data_reg <= 11'h000;
        end
        else begin
            cs <= ns;
            // capture data whenever a packet is being started
            if ((cs == IDLE || cs == WORD_1) && TX_start)
                TX_data_reg <= TX_data; 
        end 
    end

    always @(*) begin
        case (cs)
            IDLE:begin
            TX_busy=0;
            TX_link_out = 15'h0000;
            if(TX_start)
                ns=WORD_0;
            else
                ns=IDLE;
            end
            WORD_0: begin
                TX_busy=1;
                TX_link_out = {HDR,P_HDR};
                ns=WORD_1;
            end
            WORD_1:begin
            TX_busy=1;
            TX_link_out = {TX_data_reg,parity(TX_data_reg)};
            if(TX_start)
                ns=WORD_0;
            else
                ns=IDLE;
            end
            default: begin
                ns=IDLE;
                TX_link_out=15'h0000;
                TX_busy=0;
            end
        endcase
    end
endmodule
