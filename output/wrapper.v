
module TX ( clk, rst_n, TX_start, TX_data, TX_busy, TX_link_out );
  input [10:0] TX_data;
  output [14:0] TX_link_out;
  input clk, rst_n, TX_start;
  output TX_busy;
  wire   N10, N11, n1, n2, n3, n4, n5, n6, n7, n8, n9, n100, n110, n12, n13,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n23;
  wire   [1:0] cs;
  wire   [10:0] TX_data_reg;

  DFF_X1 cs_reg_0_ ( .D(N10), .CK(clk), .Q(cs[0]) );
  DFF_X1 cs_reg_1_ ( .D(N11), .CK(clk), .Q(cs[1]), .QN(n24) );
  DFF_X1 TX_data_reg_reg_10_ ( .D(n1), .CK(clk), .Q(TX_data_reg[10]), .QN(n2)
         );
  DFF_X1 TX_data_reg_reg_9_ ( .D(n3), .CK(clk), .Q(TX_data_reg[9]), .QN(n4) );
  DFF_X1 TX_data_reg_reg_8_ ( .D(n5), .CK(clk), .Q(TX_data_reg[8]), .QN(n6) );
  DFF_X1 TX_data_reg_reg_7_ ( .D(n7), .CK(clk), .Q(TX_data_reg[7]), .QN(n8) );
  DFF_X1 TX_data_reg_reg_6_ ( .D(n9), .CK(clk), .Q(TX_data_reg[6]), .QN(n100)
         );
  DFF_X1 TX_data_reg_reg_5_ ( .D(n110), .CK(clk), .Q(TX_data_reg[5]), .QN(n12)
         );
  DFF_X1 TX_data_reg_reg_4_ ( .D(n13), .CK(clk), .Q(TX_data_reg[4]), .QN(n14)
         );
  DFF_X1 TX_data_reg_reg_3_ ( .D(n15), .CK(clk), .Q(TX_data_reg[3]), .QN(n16)
         );
  DFF_X1 TX_data_reg_reg_2_ ( .D(n17), .CK(clk), .Q(TX_data_reg[2]), .QN(n18)
         );
  DFF_X1 TX_data_reg_reg_1_ ( .D(n19), .CK(clk), .Q(TX_data_reg[1]), .QN(n20)
         );
  DFF_X1 TX_data_reg_reg_0_ ( .D(n21), .CK(clk), .Q(TX_data_reg[0]), .QN(n22)
         );
  XOR2_X1 U51 ( .A(n43), .B(n44), .Z(n42) );
  XOR2_X1 U52 ( .A(n45), .B(n46), .Z(n43) );
  XOR2_X1 U53 ( .A(n48), .B(n49), .Z(n47) );
  XOR2_X1 U54 ( .A(n46), .B(n50), .Z(n49) );
  XOR2_X1 U55 ( .A(TX_data_reg[10]), .B(TX_data_reg[7]), .Z(n46) );
  XOR2_X1 U56 ( .A(n18), .B(n51), .Z(n48) );
  XOR2_X1 U57 ( .A(TX_data_reg[9]), .B(TX_data_reg[4]), .Z(n51) );
  XOR2_X1 U58 ( .A(n53), .B(n54), .Z(n52) );
  XOR2_X1 U59 ( .A(n55), .B(n44), .Z(n54) );
  XOR2_X1 U60 ( .A(TX_data_reg[6]), .B(TX_data_reg[4]), .Z(n44) );
  XOR2_X1 U61 ( .A(n16), .B(n56), .Z(n53) );
  XOR2_X1 U62 ( .A(TX_data_reg[9]), .B(TX_data_reg[8]), .Z(n56) );
  XOR2_X1 U63 ( .A(n58), .B(n59), .Z(n57) );
  XOR2_X1 U64 ( .A(TX_data_reg[8]), .B(TX_data_reg[7]), .Z(n59) );
  XOR2_X1 U65 ( .A(n45), .B(n50), .Z(n58) );
  XOR2_X1 U66 ( .A(TX_data_reg[5]), .B(TX_data_reg[3]), .Z(n50) );
  XOR2_X1 U67 ( .A(n22), .B(n55), .Z(n45) );
  XOR2_X1 U68 ( .A(TX_data_reg[1]), .B(TX_data_reg[2]), .Z(n55) );
  AOI21_X1 U3 ( .B1(n39), .B2(TX_start), .A(n25), .ZN(n28) );
  NOR2_X1 U4 ( .A1(n25), .A2(n28), .ZN(n27) );
  NOR2_X1 U5 ( .A1(n41), .A2(n25), .ZN(N11) );
  OAI21_X1 U6 ( .B1(n42), .B2(n40), .A(n41), .ZN(TX_link_out[3]) );
  NAND2_X1 U7 ( .A1(n41), .A2(n40), .ZN(TX_busy) );
  NAND2_X1 U8 ( .A1(cs[0]), .A2(n24), .ZN(n41) );
  NAND2_X1 U9 ( .A1(cs[1]), .A2(cs[0]), .ZN(n40) );
  OAI21_X1 U10 ( .B1(cs[1]), .B2(cs[0]), .A(n40), .ZN(n39) );
  OAI21_X1 U11 ( .B1(n52), .B2(n40), .A(n41), .ZN(TX_link_out[1]) );
  INV_X1 U12 ( .A(rst_n), .ZN(n25) );
  OAI21_X1 U13 ( .B1(n47), .B2(n40), .A(n41), .ZN(TX_link_out[2]) );
  OAI21_X1 U14 ( .B1(n22), .B2(n40), .A(n41), .ZN(TX_link_out[4]) );
  OAI21_X1 U15 ( .B1(n20), .B2(n40), .A(n41), .ZN(TX_link_out[5]) );
  OAI21_X1 U16 ( .B1(n16), .B2(n40), .A(n41), .ZN(TX_link_out[7]) );
  OAI21_X1 U17 ( .B1(n12), .B2(n40), .A(n41), .ZN(TX_link_out[9]) );
  OAI21_X1 U18 ( .B1(n100), .B2(n40), .A(n41), .ZN(TX_link_out[10]) );
  OAI21_X1 U19 ( .B1(n8), .B2(n40), .A(n41), .ZN(TX_link_out[11]) );
  OAI21_X1 U20 ( .B1(n6), .B2(n40), .A(n41), .ZN(TX_link_out[12]) );
  OAI21_X1 U21 ( .B1(n4), .B2(n40), .A(n41), .ZN(TX_link_out[13]) );
  OAI21_X1 U22 ( .B1(n2), .B2(n40), .A(n41), .ZN(TX_link_out[14]) );
  NOR2_X1 U23 ( .A1(n57), .A2(n40), .ZN(TX_link_out[0]) );
  NOR2_X1 U24 ( .A1(n18), .A2(n40), .ZN(TX_link_out[6]) );
  NOR2_X1 U25 ( .A1(n14), .A2(n40), .ZN(TX_link_out[8]) );
  OR2_X1 U26 ( .A1(N11), .A2(n23), .ZN(N10) );
  AND3_X1 U27 ( .A1(TX_start), .A2(n39), .A3(rst_n), .ZN(n23) );
  INV_X1 U28 ( .A(n38), .ZN(n21) );
  AOI22_X1 U29 ( .A1(TX_data[0]), .A2(n27), .B1(TX_data_reg[0]), .B2(n28), 
        .ZN(n38) );
  INV_X1 U30 ( .A(n37), .ZN(n19) );
  AOI22_X1 U31 ( .A1(TX_data[1]), .A2(n27), .B1(TX_data_reg[1]), .B2(n28), 
        .ZN(n37) );
  INV_X1 U32 ( .A(n36), .ZN(n17) );
  AOI22_X1 U33 ( .A1(TX_data[2]), .A2(n27), .B1(TX_data_reg[2]), .B2(n28), 
        .ZN(n36) );
  INV_X1 U34 ( .A(n35), .ZN(n15) );
  AOI22_X1 U35 ( .A1(TX_data[3]), .A2(n27), .B1(TX_data_reg[3]), .B2(n28), 
        .ZN(n35) );
  INV_X1 U36 ( .A(n34), .ZN(n13) );
  AOI22_X1 U37 ( .A1(TX_data[4]), .A2(n27), .B1(TX_data_reg[4]), .B2(n28), 
        .ZN(n34) );
  INV_X1 U38 ( .A(n33), .ZN(n110) );
  AOI22_X1 U39 ( .A1(TX_data[5]), .A2(n27), .B1(TX_data_reg[5]), .B2(n28), 
        .ZN(n33) );
  INV_X1 U40 ( .A(n32), .ZN(n9) );
  AOI22_X1 U41 ( .A1(TX_data[6]), .A2(n27), .B1(TX_data_reg[6]), .B2(n28), 
        .ZN(n32) );
  INV_X1 U42 ( .A(n31), .ZN(n7) );
  AOI22_X1 U43 ( .A1(TX_data[7]), .A2(n27), .B1(TX_data_reg[7]), .B2(n28), 
        .ZN(n31) );
  INV_X1 U44 ( .A(n30), .ZN(n5) );
  AOI22_X1 U45 ( .A1(TX_data[8]), .A2(n27), .B1(TX_data_reg[8]), .B2(n28), 
        .ZN(n30) );
  INV_X1 U46 ( .A(n29), .ZN(n3) );
  AOI22_X1 U47 ( .A1(TX_data[9]), .A2(n27), .B1(TX_data_reg[9]), .B2(n28), 
        .ZN(n29) );
  INV_X1 U48 ( .A(n26), .ZN(n1) );
  AOI22_X1 U49 ( .A1(TX_data[10]), .A2(n27), .B1(TX_data_reg[10]), .B2(n28), 
        .ZN(n26) );
endmodule


module rx ( clk, rst_n, rx_link_in, rx_data, rx_valid, rx_error );
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n;
  output rx_valid, rx_error;
  wire   current_state, N12, N32, N33, n1, n3, n4, n5, n6, n7, n8, n9, n10,
         n11, n120, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24,
         n25, n26, n27, n28, n29, n31, n320, n330, n34, n35, n36, n37, n38,
         n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52,
         n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66,
         n67, n2;

  DFF_X1 current_state_reg ( .D(N12), .CK(clk), .Q(current_state), .QN(n1) );
  DFF_X1 rx_valid_reg ( .D(N32), .CK(clk), .Q(rx_valid) );
  DFF_X1 rx_error_reg ( .D(N33), .CK(clk), .Q(rx_error) );
  DFF_X1 rx_data_reg_10_ ( .D(n67), .CK(clk), .Q(rx_data[10]) );
  DFF_X1 rx_data_reg_9_ ( .D(n66), .CK(clk), .Q(rx_data[9]) );
  DFF_X1 rx_data_reg_8_ ( .D(n65), .CK(clk), .Q(rx_data[8]) );
  DFF_X1 rx_data_reg_7_ ( .D(n64), .CK(clk), .Q(rx_data[7]) );
  DFF_X1 rx_data_reg_6_ ( .D(n63), .CK(clk), .Q(rx_data[6]) );
  DFF_X1 rx_data_reg_5_ ( .D(n62), .CK(clk), .Q(rx_data[5]) );
  DFF_X1 rx_data_reg_4_ ( .D(n61), .CK(clk), .Q(rx_data[4]) );
  DFF_X1 rx_data_reg_3_ ( .D(n60), .CK(clk), .Q(rx_data[3]) );
  DFF_X1 rx_data_reg_2_ ( .D(n59), .CK(clk), .Q(rx_data[2]) );
  DFF_X1 rx_data_reg_1_ ( .D(n58), .CK(clk), .Q(rx_data[1]) );
  DFF_X1 rx_data_reg_0_ ( .D(n57), .CK(clk), .Q(rx_data[0]) );
  XOR2_X1 U61 ( .A(n36), .B(n37), .Z(n35) );
  XOR2_X1 U62 ( .A(rx_link_in[0]), .B(n38), .Z(n37) );
  XOR2_X1 U63 ( .A(n39), .B(n40), .Z(n36) );
  XOR2_X1 U64 ( .A(n41), .B(n42), .Z(n34) );
  XOR2_X1 U65 ( .A(n44), .B(n45), .Z(n41) );
  XOR2_X1 U66 ( .A(n47), .B(n48), .Z(n330) );
  XOR2_X1 U67 ( .A(rx_link_in[2]), .B(n49), .Z(n48) );
  XOR2_X1 U68 ( .A(n50), .B(n51), .Z(n47) );
  XOR2_X1 U69 ( .A(n52), .B(n53), .Z(n320) );
  XOR2_X1 U70 ( .A(n45), .B(n51), .Z(n53) );
  XOR2_X1 U71 ( .A(n39), .B(rx_link_in[3]), .Z(n52) );
  INV_X1 U3 ( .A(n31), .ZN(n4) );
  OR2_X1 U4 ( .A1(n3), .A2(n18), .ZN(n16) );
  NAND4_X1 U5 ( .A1(n320), .A2(n330), .A3(n34), .A4(n35), .ZN(n31) );
  AOI21_X1 U6 ( .B1(n4), .B2(current_state), .A(n3), .ZN(n18) );
  XNOR2_X1 U7 ( .A(n14), .B(rx_link_in[6]), .ZN(n46) );
  XNOR2_X1 U8 ( .A(n7), .B(rx_link_in[11]), .ZN(n38) );
  XNOR2_X1 U9 ( .A(n10), .B(rx_link_in[7]), .ZN(n40) );
  XNOR2_X1 U10 ( .A(rx_link_in[12]), .B(n46), .ZN(n44) );
  XNOR2_X1 U11 ( .A(rx_link_in[13]), .B(n40), .ZN(n50) );
  XNOR2_X1 U12 ( .A(rx_link_in[4]), .B(n46), .ZN(n39) );
  INV_X1 U13 ( .A(rx_link_in[5]), .ZN(n14) );
  OAI21_X1 U14 ( .B1(n15), .B2(n16), .A(n17), .ZN(n57) );
  NAND2_X1 U15 ( .A1(rx_data[0]), .A2(n18), .ZN(n17) );
  OAI21_X1 U16 ( .B1(n14), .B2(n16), .A(n19), .ZN(n58) );
  NAND2_X1 U17 ( .A1(rx_data[1]), .A2(n18), .ZN(n19) );
  OAI21_X1 U18 ( .B1(n13), .B2(n16), .A(n20), .ZN(n59) );
  INV_X1 U19 ( .A(rx_link_in[6]), .ZN(n13) );
  NAND2_X1 U20 ( .A1(rx_data[2]), .A2(n18), .ZN(n20) );
  OAI21_X1 U21 ( .B1(n120), .B2(n16), .A(n21), .ZN(n60) );
  NAND2_X1 U22 ( .A1(rx_data[3]), .A2(n18), .ZN(n21) );
  OAI21_X1 U23 ( .B1(n11), .B2(n16), .A(n22), .ZN(n61) );
  NAND2_X1 U24 ( .A1(rx_data[4]), .A2(n18), .ZN(n22) );
  OAI21_X1 U25 ( .B1(n10), .B2(n16), .A(n23), .ZN(n62) );
  NAND2_X1 U26 ( .A1(rx_data[5]), .A2(n18), .ZN(n23) );
  OAI21_X1 U27 ( .B1(n9), .B2(n16), .A(n24), .ZN(n63) );
  NAND2_X1 U28 ( .A1(rx_data[6]), .A2(n18), .ZN(n24) );
  OAI21_X1 U29 ( .B1(n8), .B2(n16), .A(n25), .ZN(n64) );
  INV_X1 U30 ( .A(rx_link_in[11]), .ZN(n8) );
  NAND2_X1 U31 ( .A1(rx_data[7]), .A2(n18), .ZN(n25) );
  OAI21_X1 U32 ( .B1(n7), .B2(n16), .A(n26), .ZN(n65) );
  NAND2_X1 U33 ( .A1(rx_data[8]), .A2(n18), .ZN(n26) );
  OAI21_X1 U34 ( .B1(n6), .B2(n16), .A(n27), .ZN(n66) );
  NAND2_X1 U35 ( .A1(rx_data[9]), .A2(n18), .ZN(n27) );
  OAI21_X1 U36 ( .B1(n5), .B2(n16), .A(n28), .ZN(n67) );
  NAND2_X1 U37 ( .A1(rx_data[10]), .A2(n18), .ZN(n28) );
  INV_X1 U38 ( .A(rx_link_in[9]), .ZN(n10) );
  NOR4_X1 U39 ( .A1(n29), .A2(n3), .A3(n31), .A4(current_state), .ZN(N12) );
  NAND4_X1 U40 ( .A1(rx_link_in[14]), .A2(rx_link_in[10]), .A3(n54), .A4(n55), 
        .ZN(n29) );
  NOR3_X1 U41 ( .A1(n6), .A2(n14), .A3(n15), .ZN(n54) );
  NOR4_X1 U42 ( .A1(n56), .A2(n7), .A3(rx_link_in[8]), .A4(rx_link_in[6]), 
        .ZN(n55) );
  NAND3_X1 U43 ( .A1(rx_link_in[9]), .A2(rx_link_in[11]), .A3(rx_link_in[7]), 
        .ZN(n56) );
  AOI211_X1 U44 ( .C1(n1), .C2(n29), .A(n3), .B(n4), .ZN(N33) );
  XNOR2_X1 U45 ( .A(n11), .B(rx_link_in[6]), .ZN(n49) );
  XNOR2_X1 U46 ( .A(n5), .B(rx_link_in[11]), .ZN(n51) );
  XNOR2_X1 U47 ( .A(n9), .B(rx_link_in[8]), .ZN(n45) );
  INV_X1 U48 ( .A(rst_n), .ZN(n3) );
  XNOR2_X1 U49 ( .A(n6), .B(n43), .ZN(n42) );
  XNOR2_X1 U50 ( .A(n120), .B(rx_link_in[1]), .ZN(n43) );
  INV_X1 U51 ( .A(rx_link_in[12]), .ZN(n7) );
  INV_X1 U52 ( .A(rx_link_in[13]), .ZN(n6) );
  OR2_X1 U53 ( .A1(N12), .A2(n2), .ZN(N32) );
  AND3_X1 U54 ( .A1(current_state), .A2(n4), .A3(rst_n), .ZN(n2) );
  INV_X1 U55 ( .A(rx_link_in[7]), .ZN(n120) );
  INV_X1 U56 ( .A(rx_link_in[10]), .ZN(n9) );
  INV_X1 U57 ( .A(rx_link_in[14]), .ZN(n5) );
  INV_X1 U58 ( .A(rx_link_in[8]), .ZN(n11) );
  INV_X1 U59 ( .A(rx_link_in[4]), .ZN(n15) );
endmodule


module wrapper ( clk, rst_n, TX_start, TX_data, TX_busy, TX_link_out, 
        rx_link_in, rx_data, rx_valid, rx_error );
  input [10:0] TX_data;
  output [14:0] TX_link_out;
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n, TX_start;
  output TX_busy, rx_valid, rx_error;


  TX tx_inst ( .clk(clk), .rst_n(rst_n), .TX_start(TX_start), .TX_data(TX_data), .TX_busy(TX_busy), .TX_link_out(TX_link_out) );
  rx rx_inst ( .clk(clk), .rst_n(rst_n), .rx_link_in(rx_link_in), .rx_data(
        rx_data), .rx_valid(rx_valid), .rx_error(rx_error) );
endmodule

