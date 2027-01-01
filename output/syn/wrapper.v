
module TX ( clk, rst_n, TX_start, TX_data, TX_busy, TX_link_out );
  input [10:0] TX_data;
  output [14:0] TX_link_out;
  input clk, rst_n, TX_start;
  output TX_busy;
  wire   N10, N11, n1, n2, n3, n4, n5, n6, n7, n8, n9, n100, n110, n12, n13,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n23, n60, n61, n62, n63;
  wire   [1:0] cs;
  wire   [10:0] TX_data_reg;

  DFF_X1 cs_reg_1_ ( .D(N11), .CK(clk), .Q(cs[1]), .QN(n24) );
  XOR2_X1 U51 ( .A(n45), .B(n46), .Z(n44) );
  XOR2_X1 U52 ( .A(n48), .B(n49), .Z(n47) );
  XOR2_X1 U53 ( .A(n46), .B(n50), .Z(n49) );
  XOR2_X1 U54 ( .A(TX_data_reg[10]), .B(TX_data_reg[7]), .Z(n46) );
  XOR2_X1 U55 ( .A(n18), .B(n51), .Z(n48) );
  XOR2_X1 U56 ( .A(TX_data_reg[9]), .B(TX_data_reg[4]), .Z(n51) );
  XOR2_X1 U57 ( .A(n53), .B(n54), .Z(n52) );
  XOR2_X1 U58 ( .A(n55), .B(n43), .Z(n54) );
  XOR2_X1 U59 ( .A(n100), .B(n14), .Z(n43) );
  XOR2_X1 U60 ( .A(n16), .B(n56), .Z(n53) );
  XOR2_X1 U61 ( .A(TX_data_reg[9]), .B(TX_data_reg[8]), .Z(n56) );
  XOR2_X1 U62 ( .A(n58), .B(n59), .Z(n57) );
  XOR2_X1 U63 ( .A(n45), .B(n50), .Z(n59) );
  XOR2_X1 U64 ( .A(TX_data_reg[5]), .B(TX_data_reg[3]), .Z(n50) );
  XOR2_X1 U65 ( .A(TX_data_reg[0]), .B(n55), .Z(n45) );
  XOR2_X1 U67 ( .A(n8), .B(TX_data_reg[8]), .Z(n58) );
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
  DFF_X1 TX_data_reg_reg_0_ ( .D(n21), .CK(clk), .Q(TX_data_reg[0]), .QN(n22)
         );
  DFF_X1 TX_data_reg_reg_1_ ( .D(n19), .CK(clk), .Q(TX_data_reg[1]), .QN(n20)
         );
  DFF_X1 cs_reg_0_ ( .D(N10), .CK(clk), .Q(cs[0]) );
  XNOR2_X1 U3 ( .A(n20), .B(TX_data_reg[2]), .ZN(n55) );
  OAI21_X1 U4 ( .B1(cs[1]), .B2(cs[0]), .A(n40), .ZN(n23) );
  NOR2_X1 U5 ( .A1(n41), .A2(n25), .ZN(N11) );
  OAI21_X1 U6 ( .B1(n42), .B2(n40), .A(n41), .ZN(TX_link_out[3]) );
  XNOR2_X1 U7 ( .A(n43), .B(n44), .ZN(n42) );
  NAND2_X1 U8 ( .A1(n41), .A2(n40), .ZN(TX_busy) );
  NAND2_X1 U9 ( .A1(cs[0]), .A2(n24), .ZN(n41) );
  INV_X1 U10 ( .A(rst_n), .ZN(n25) );
  OAI21_X1 U11 ( .B1(n52), .B2(n40), .A(n41), .ZN(TX_link_out[1]) );
  OAI21_X1 U12 ( .B1(n47), .B2(n40), .A(n41), .ZN(TX_link_out[2]) );
  OAI21_X1 U13 ( .B1(n22), .B2(n40), .A(n41), .ZN(TX_link_out[4]) );
  OAI21_X1 U14 ( .B1(n20), .B2(n40), .A(n41), .ZN(TX_link_out[5]) );
  OAI21_X1 U15 ( .B1(n16), .B2(n40), .A(n41), .ZN(TX_link_out[7]) );
  OAI21_X1 U16 ( .B1(n12), .B2(n40), .A(n41), .ZN(TX_link_out[9]) );
  OAI21_X1 U17 ( .B1(n100), .B2(n40), .A(n41), .ZN(TX_link_out[10]) );
  OAI21_X1 U18 ( .B1(n8), .B2(n40), .A(n41), .ZN(TX_link_out[11]) );
  OAI21_X1 U19 ( .B1(n6), .B2(n40), .A(n41), .ZN(TX_link_out[12]) );
  OAI21_X1 U20 ( .B1(n4), .B2(n40), .A(n41), .ZN(TX_link_out[13]) );
  OAI21_X1 U21 ( .B1(n2), .B2(n40), .A(n41), .ZN(TX_link_out[14]) );
  NOR2_X1 U22 ( .A1(n57), .A2(n40), .ZN(TX_link_out[0]) );
  NOR2_X1 U23 ( .A1(n18), .A2(n40), .ZN(TX_link_out[6]) );
  NOR2_X1 U24 ( .A1(n14), .A2(n40), .ZN(TX_link_out[8]) );
  OR2_X1 U25 ( .A1(N11), .A2(n60), .ZN(N10) );
  AND3_X1 U26 ( .A1(TX_start), .A2(n23), .A3(rst_n), .ZN(n60) );
  INV_X1 U27 ( .A(n38), .ZN(n21) );
  INV_X1 U28 ( .A(n37), .ZN(n19) );
  INV_X1 U29 ( .A(n36), .ZN(n17) );
  INV_X1 U30 ( .A(n35), .ZN(n15) );
  INV_X1 U31 ( .A(n34), .ZN(n13) );
  INV_X1 U32 ( .A(n32), .ZN(n9) );
  INV_X1 U33 ( .A(n30), .ZN(n5) );
  INV_X1 U34 ( .A(n26), .ZN(n1) );
  INV_X1 U35 ( .A(n33), .ZN(n110) );
  INV_X1 U36 ( .A(n31), .ZN(n7) );
  INV_X1 U37 ( .A(n29), .ZN(n3) );
  AOI21_X2 U38 ( .B1(n23), .B2(TX_start), .A(n25), .ZN(n61) );
  AOI21_X1 U39 ( .B1(n39), .B2(TX_start), .A(n25), .ZN(n28) );
  OAI21_X1 U40 ( .B1(cs[1]), .B2(cs[0]), .A(n40), .ZN(n39) );
  NOR2_X1 U41 ( .A1(n25), .A2(n28), .ZN(n62) );
  NOR2_X1 U42 ( .A1(n25), .A2(n28), .ZN(n63) );
  NOR2_X1 U43 ( .A1(n25), .A2(n28), .ZN(n27) );
  AOI22_X1 U44 ( .A1(TX_data[10]), .A2(n62), .B1(TX_data_reg[10]), .B2(n61), 
        .ZN(n26) );
  AOI22_X1 U45 ( .A1(TX_data[9]), .A2(n63), .B1(TX_data_reg[9]), .B2(n61), 
        .ZN(n29) );
  AOI22_X1 U46 ( .A1(TX_data[8]), .A2(n62), .B1(TX_data_reg[8]), .B2(n61), 
        .ZN(n30) );
  AOI22_X1 U47 ( .A1(TX_data[7]), .A2(n63), .B1(TX_data_reg[7]), .B2(n61), 
        .ZN(n31) );
  AOI22_X1 U48 ( .A1(TX_data[6]), .A2(n62), .B1(TX_data_reg[6]), .B2(n61), 
        .ZN(n32) );
  AOI22_X1 U49 ( .A1(TX_data[5]), .A2(n63), .B1(TX_data_reg[5]), .B2(n61), 
        .ZN(n33) );
  AOI22_X1 U50 ( .A1(TX_data[4]), .A2(n62), .B1(TX_data_reg[4]), .B2(n61), 
        .ZN(n34) );
  AOI22_X1 U66 ( .A1(TX_data[3]), .A2(n27), .B1(TX_data_reg[3]), .B2(n61), 
        .ZN(n35) );
  AOI22_X1 U68 ( .A1(TX_data[2]), .A2(n27), .B1(TX_data_reg[2]), .B2(n61), 
        .ZN(n36) );
  AOI22_X1 U69 ( .A1(TX_data[1]), .A2(n27), .B1(TX_data_reg[1]), .B2(n61), 
        .ZN(n37) );
  AOI22_X1 U70 ( .A1(TX_data[0]), .A2(n27), .B1(TX_data_reg[0]), .B2(n61), 
        .ZN(n38) );
  NAND2_X4 U71 ( .A1(cs[1]), .A2(cs[0]), .ZN(n40) );
endmodule


module rx ( clk, rst_n, rx_link_in, rx_data, rx_valid, rx_error );
  input [14:0] rx_link_in;
  output [10:0] rx_data;
  input clk, rst_n;
  output rx_valid, rx_error;
  wire   current_state, N12, N32, N33, n1, n7, n55, n56, n57, n58, n59, n60,
         n61, n62, n63, n64, n65, n66, n67, n2, n3, n4, n5, n6, n8, n9, n10,
         n11, n120, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24,
         n25, n26, n27, n28, n29, n30, n31, n320, n330, n34, n35, n36, n37,
         n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51,
         n52, n53, n54, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78,
         n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92,
         n93, n94, n95, n96, n97, n98;

  DFF_X1 current_state_reg ( .D(N12), .CK(clk), .Q(current_state), .QN(n1) );
  DFF_X1 rx_valid_reg ( .D(N32), .CK(clk), .Q(rx_valid) );
  DFF_X1 rx_data_reg_7_ ( .D(n64), .CK(clk), .Q(rx_data[7]), .QN(n88) );
  DFF_X1 rx_data_reg_6_ ( .D(n63), .CK(clk), .Q(rx_data[6]), .QN(n86) );
  DFF_X1 rx_data_reg_3_ ( .D(n60), .CK(clk), .Q(rx_data[3]), .QN(n80) );
  DFF_X1 rx_data_reg_0_ ( .D(n57), .CK(clk), .Q(rx_data[0]), .QN(n75) );
  NAND3_X1 U71 ( .A1(rx_link_in[9]), .A2(rx_link_in[11]), .A3(rx_link_in[7]), 
        .ZN(n56) );
  DFF_X1 rx_data_reg_9_ ( .D(n66), .CK(clk), .Q(rx_data[9]), .QN(n91) );
  DFF_X1 rx_data_reg_10_ ( .D(n67), .CK(clk), .Q(rx_data[10]), .QN(n93) );
  DFF_X1 rx_data_reg_2_ ( .D(n59), .CK(clk), .Q(rx_data[2]), .QN(n79) );
  DFF_X1 rx_data_reg_5_ ( .D(n62), .CK(clk), .Q(rx_data[5]), .QN(n84) );
  DFF_X1 rx_data_reg_4_ ( .D(n61), .CK(clk), .Q(rx_data[4]), .QN(n82) );
  DFF_X1 rx_data_reg_8_ ( .D(n65), .CK(clk), .Q(rx_data[8]), .QN(n90) );
  DFF_X1 rx_data_reg_1_ ( .D(n58), .CK(clk), .Q(rx_data[1]), .QN(n77) );
  DFF_X2 rx_error_reg ( .D(N33), .CK(clk), .Q(rx_error) );
  XNOR2_X2 U3 ( .A(n330), .B(rx_link_in[3]), .ZN(n38) );
  NAND2_X2 U4 ( .A1(n24), .A2(n25), .ZN(n69) );
  BUF_X4 U5 ( .A(n94), .Z(n2) );
  CLKBUF_X1 U6 ( .A(n69), .Z(n4) );
  XNOR2_X1 U7 ( .A(rx_link_in[10]), .B(rx_link_in[8]), .ZN(n49) );
  XNOR2_X1 U8 ( .A(rx_link_in[14]), .B(rx_link_in[11]), .ZN(n39) );
  XNOR2_X1 U9 ( .A(rx_link_in[9]), .B(rx_link_in[7]), .ZN(n16) );
  INV_X1 U10 ( .A(rx_link_in[4]), .ZN(n76) );
  XNOR2_X1 U11 ( .A(rx_link_in[6]), .B(rx_link_in[5]), .ZN(n28) );
  NAND2_X2 U12 ( .A1(n6), .A2(rst_n), .ZN(n8) );
  OAI21_X2 U13 ( .B1(n74), .B2(n1), .A(rst_n), .ZN(n94) );
  OAI21_X2 U14 ( .B1(n17), .B2(n1), .A(rst_n), .ZN(n6) );
  AOI211_X2 U15 ( .C1(n1), .C2(n73), .A(n72), .B(n27), .ZN(N33) );
  CLKBUF_X1 U16 ( .A(n54), .Z(n13) );
  NAND2_X1 U17 ( .A1(n21), .A2(n20), .ZN(n3) );
  XNOR2_X2 U18 ( .A(n14), .B(n16), .ZN(n47) );
  NAND2_X1 U19 ( .A1(n21), .A2(n20), .ZN(n70) );
  OAI21_X1 U20 ( .B1(n17), .B2(n1), .A(rst_n), .ZN(n5) );
  NAND2_X1 U21 ( .A1(n5), .A2(rst_n), .ZN(n95) );
  XNOR2_X2 U22 ( .A(n47), .B(n46), .ZN(n68) );
  NAND2_X1 U23 ( .A1(n53), .A2(n52), .ZN(n11) );
  NAND2_X1 U24 ( .A1(n9), .A2(n10), .ZN(n120) );
  NAND2_X1 U25 ( .A1(n120), .A2(n11), .ZN(n54) );
  INV_X1 U26 ( .A(n53), .ZN(n9) );
  INV_X1 U27 ( .A(n52), .ZN(n10) );
  NAND2_X1 U28 ( .A1(n320), .A2(n31), .ZN(n14) );
  NAND2_X1 U29 ( .A1(n320), .A2(n31), .ZN(n330) );
  AND4_X2 U30 ( .A1(n15), .A2(n26), .A3(n4), .A4(n13), .ZN(n27) );
  CLKBUF_X1 U31 ( .A(n68), .Z(n15) );
  NAND4_X1 U32 ( .A1(n68), .A2(n70), .A3(n69), .A4(n54), .ZN(n17) );
  NAND2_X1 U33 ( .A1(n38), .A2(n37), .ZN(n20) );
  NAND2_X1 U34 ( .A1(n18), .A2(n19), .ZN(n21) );
  INV_X1 U35 ( .A(n38), .ZN(n18) );
  INV_X1 U36 ( .A(n37), .ZN(n19) );
  XNOR2_X1 U37 ( .A(rx_link_in[6]), .B(rx_link_in[5]), .ZN(n29) );
  NAND2_X1 U38 ( .A1(n43), .A2(n42), .ZN(n24) );
  NAND2_X1 U39 ( .A1(n22), .A2(n23), .ZN(n25) );
  INV_X1 U40 ( .A(n43), .ZN(n22) );
  INV_X1 U41 ( .A(n42), .ZN(n23) );
  CLKBUF_X1 U42 ( .A(n3), .Z(n26) );
  NAND2_X1 U43 ( .A1(n29), .A2(rx_link_in[4]), .ZN(n31) );
  NAND2_X1 U44 ( .A1(n30), .A2(n76), .ZN(n320) );
  INV_X1 U45 ( .A(n28), .ZN(n30) );
  XNOR2_X2 U46 ( .A(rx_link_in[9]), .B(rx_link_in[7]), .ZN(n44) );
  INV_X1 U47 ( .A(rx_link_in[9]), .ZN(n85) );
  NAND4_X1 U48 ( .A1(n68), .A2(n3), .A3(n69), .A4(n54), .ZN(n74) );
  XNOR2_X1 U49 ( .A(n51), .B(rx_link_in[7]), .ZN(n52) );
  XNOR2_X1 U50 ( .A(rx_link_in[12]), .B(rx_link_in[13]), .ZN(n51) );
  XNOR2_X1 U51 ( .A(n41), .B(n34), .ZN(n42) );
  XNOR2_X1 U52 ( .A(rx_link_in[13]), .B(rx_link_in[8]), .ZN(n41) );
  NOR4_X1 U53 ( .A1(n56), .A2(n7), .A3(rx_link_in[8]), .A4(n34), .ZN(n55) );
  XNOR2_X1 U54 ( .A(n45), .B(rx_link_in[0]), .ZN(n46) );
  XNOR2_X1 U55 ( .A(rx_link_in[12]), .B(rx_link_in[11]), .ZN(n45) );
  XNOR2_X1 U56 ( .A(n50), .B(n49), .ZN(n53) );
  XNOR2_X1 U57 ( .A(n49), .B(n39), .ZN(n37) );
  XNOR2_X2 U58 ( .A(rx_link_in[6]), .B(rx_link_in[5]), .ZN(n48) );
  INV_X1 U59 ( .A(n35), .ZN(n34) );
  INV_X1 U60 ( .A(rx_link_in[6]), .ZN(n35) );
  XNOR2_X1 U61 ( .A(n40), .B(n39), .ZN(n43) );
  XNOR2_X1 U62 ( .A(n44), .B(rx_link_in[2]), .ZN(n40) );
  XNOR2_X1 U63 ( .A(n48), .B(rx_link_in[1]), .ZN(n50) );
  INV_X1 U64 ( .A(rx_link_in[5]), .ZN(n78) );
  INV_X1 U65 ( .A(rx_link_in[10]), .ZN(n87) );
  NOR3_X1 U66 ( .A1(n76), .A2(n78), .A3(n87), .ZN(n36) );
  NAND4_X1 U67 ( .A1(n55), .A2(rx_link_in[14]), .A3(rx_link_in[13]), .A4(n36), 
        .ZN(n73) );
  INV_X1 U68 ( .A(n73), .ZN(n71) );
  INV_X1 U69 ( .A(rx_link_in[14]), .ZN(n96) );
  NAND4_X1 U70 ( .A1(rst_n), .A2(n71), .A3(n27), .A4(n1), .ZN(n98) );
  INV_X1 U72 ( .A(n98), .ZN(N12) );
  INV_X1 U73 ( .A(rst_n), .ZN(n72) );
  OAI22_X1 U74 ( .A1(n76), .A2(n8), .B1(n2), .B2(n75), .ZN(n57) );
  OAI22_X1 U75 ( .A1(n78), .A2(n8), .B1(n2), .B2(n77), .ZN(n58) );
  OAI22_X1 U76 ( .A1(n35), .A2(n95), .B1(n2), .B2(n79), .ZN(n59) );
  INV_X1 U77 ( .A(rx_link_in[7]), .ZN(n81) );
  OAI22_X1 U78 ( .A1(n81), .A2(n95), .B1(n2), .B2(n80), .ZN(n60) );
  INV_X1 U79 ( .A(rx_link_in[8]), .ZN(n83) );
  OAI22_X1 U80 ( .A1(n83), .A2(n8), .B1(n2), .B2(n82), .ZN(n61) );
  OAI22_X1 U81 ( .A1(n85), .A2(n95), .B1(n2), .B2(n84), .ZN(n62) );
  OAI22_X1 U82 ( .A1(n87), .A2(n8), .B1(n2), .B2(n86), .ZN(n63) );
  INV_X1 U83 ( .A(rx_link_in[11]), .ZN(n89) );
  OAI22_X1 U84 ( .A1(n89), .A2(n95), .B1(n2), .B2(n88), .ZN(n64) );
  INV_X1 U85 ( .A(rx_link_in[12]), .ZN(n7) );
  OAI22_X1 U86 ( .A1(n7), .A2(n8), .B1(n2), .B2(n90), .ZN(n65) );
  INV_X1 U87 ( .A(rx_link_in[13]), .ZN(n92) );
  OAI22_X1 U88 ( .A1(n92), .A2(n8), .B1(n2), .B2(n91), .ZN(n66) );
  OAI22_X1 U89 ( .A1(n96), .A2(n8), .B1(n2), .B2(n93), .ZN(n67) );
  NAND3_X1 U90 ( .A1(current_state), .A2(rst_n), .A3(n27), .ZN(n97) );
  NAND2_X1 U91 ( .A1(n98), .A2(n97), .ZN(N32) );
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

