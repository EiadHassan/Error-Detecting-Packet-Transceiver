module wrapper (
    input wire clk,rst_n,TX_start,
    input wire [10:0] TX_data,
    output wire TX_busy,
    output wire [14:0] TX_link_out,
    input wire [14:0] rx_link_in,
    output wire [10:0] rx_data,
    output wire rx_valid,rx_error
);
    TX tx_inst(clk,rst_n,TX_start,TX_data,TX_busy,TX_link_out);
    rx rx_inst(clk,rst_n,rx_link_in,rx_data,rx_valid,rx_error);
endmodule
