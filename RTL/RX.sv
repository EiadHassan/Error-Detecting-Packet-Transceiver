module rx (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [14:0] rx_link_in,
    output reg  [10:0] rx_data,
    output reg         rx_valid,
    output reg         rx_error
);

    localparam WAIT_HDR =1'b0,RX_DATA=1'b1;

    localparam [10:0] HDR = 11'h7EB;
    localparam [3:0] P_HDR = 4'b1110;

    reg current_state, next_state;

    function [3:0] calc_parity;
    input [10:0] d;
    begin
        calc_parity = { d[0]^d[1]^d[2]^d[4]^d[6]^d[7]^d[10],   
                        d[2]^d[3]^d[4]^d[5]^d[7]^d[9]^d[10],   
                        d[1]^d[2]^d[3]^d[4]^d[6]^d[8]^d[9],    
                        d[0]^d[1]^d[2]^d[3]^d[5]^d[7]^d[8] };  
    end
    endfunction

    wire [10:0] word_data;
    wire [3:0]  word_par, syn;
    wire        hdr_match;

    //INPUT DATA EXTRACTION
    
    assign word_data = rx_link_in[14:4];
    assign word_par  = rx_link_in[3:0];
    assign syn       = calc_parity(word_data)^word_par;
    assign hdr_match = (word_data == HDR);

    // STATE REGISTER

    always @(posedge clk ) begin
    if (!rst_n)
        current_state <= WAIT_HDR;
    else
        current_state <= next_state;
    end

    // NEXT STATE LOGIC

    always @(*) begin

        case (current_state)
            WAIT_HDR: begin
               if (hdr_match && (syn== 4'b0000)) begin
                  next_state = RX_DATA;
               end else begin
                  next_state = WAIT_HDR;
               end
             end
             RX_DATA: begin
                next_state = WAIT_HDR;
             end
             default: next_state = WAIT_HDR;
        endcase
    end

    // OUTPUT LOGIC

    always @(posedge clk ) begin
    if (!rst_n) begin
        rx_data  <= 11'b0;
        rx_valid <= 1'b0;
        rx_error <= 1'b0;
    end else begin
        rx_valid <= 1'b0;                     
        rx_error <= 1'b0;

        case (current_state)
            WAIT_HDR: begin
                if (hdr_match) begin
                    if (syn == 4'b0000)
                        rx_valid <= 1'b1;     
                    else
                        rx_error <= 1'b1;     
                end                           
            end

            RX_DATA: begin
                if (syn == 4'b0000) begin
                    rx_valid <= 1'b1;         
                    rx_data  <= word_data;    
                end else begin
                    rx_error <= 1'b1;         
                end
            end

        endcase
    end
end

endmodule