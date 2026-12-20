module fir
  (input  clk,
   input  [15:0] din,
   output [15:0] dout);
  (* src="rtl/fir.vhd:36.10" *) reg [255:0] taps;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n8;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n9;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n10;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n11;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n12;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n13;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n14;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n15;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n16;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n17;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n18;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n19;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n20;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n21;
  (* src="rtl/fir.vhd:46.24" *) wire [15:0] n22;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n23;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n26;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n27;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n28;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n30;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n32;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n35;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n36;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n37;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n38;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n39;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n42;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n43;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n44;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n45;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n46;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n49;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n50;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n51;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n52;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n53;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n56;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n57;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n58;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n59;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n60;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n63;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n64;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n65;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n66;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n67;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n70;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n71;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n72;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n73;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n74;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n77;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n78;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n79;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n80;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n81;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n84;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n85;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n86;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n87;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n88;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n91;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n92;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n93;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n94;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n95;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n98;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n99;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n100;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n101;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n102;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n105;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n106;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n107;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n108;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n109;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n112;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n113;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n114;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n115;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n116;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n119;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n120;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n121;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n122;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n123;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n126;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n127;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n128;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n129;
  (* src="rtl/fir.vhd:52.45" *) wire [15:0] n130;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n133;
  (* src="rtl/fir.vhd:52.39" *) wire [31:0] n134;
  (* src="rtl/fir.vhd:52.22" *) wire [35:0] n135;
  (* src="rtl/fir.vhd:52.20" *) wire [35:0] n136;
  (* src="rtl/fir.vhd:56.18" *) wire [35:0] n138;
  (* src="rtl/fir.vhd:57.18" *) wire n140;
  (* src="rtl/fir.vhd:59.21" *) wire n142;
  (* src="rtl/fir.vhd:62.17" *) wire [15:0] n143;
  (* src="rtl/fir.vhd:59.7" *) wire [15:0] n145;
  (* src="rtl/fir.vhd:57.7" *) wire [15:0] n147;
  (* src="rtl/fir.vhd:42.5" *) wire [255:0] n149;
  (* src="rtl/fir.vhd:42.5" *) reg [15:0] n154;
  (* src="rtl/fir.vhd:42.5" *) reg [255:0] n155;
  assign dout = n154; //(module output)
  /*# rtl/fir.vhd:36:10 */
  (* src="rtl/fir.vhd:36.10" *) always @*
    taps = n155; // (isignal)
  (* src="rtl/fir.vhd:36.10" *) initial
    taps = 256'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:46:24 */
  assign n8 = taps[255:240]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n9 = taps[239:224]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n10 = taps[223:208]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n11 = taps[207:192]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n12 = taps[191:176]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n13 = taps[175:160]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n14 = taps[159:144]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n15 = taps[143:128]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n16 = taps[127:112]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n17 = taps[111:96]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n18 = taps[95:80]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n19 = taps[79:64]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n20 = taps[63:48]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n21 = taps[47:32]; // extract
  /*# rtl/fir.vhd:46:24 */
  assign n22 = taps[31:16]; // extract
  /*# rtl/fir.vhd:52:45 */
  assign n23 = taps[255:240]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n26 = {{16{n23[15]}}, n23}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n27 = $signed(32'b11111111111111111111111111010110) * (* src="rtl/fir.vhd:52.39" *) $signed(n26); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n28 = {{4{n27[31]}}, n27}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n30 = 36'b000000000000000000000000000000000000 + (* src="rtl/fir.vhd:52.20" *) n28;
  /*# rtl/fir.vhd:52:45 */
  assign n32 = taps[239:224]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n35 = {{16{n32[15]}}, n32}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n36 = $signed(32'b11111111111111111111111101001111) * (* src="rtl/fir.vhd:52.39" *) $signed(n35); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n37 = {{4{n36[31]}}, n36}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n38 = n30 + (* src="rtl/fir.vhd:52.20" *) n37;
  /*# rtl/fir.vhd:52:45 */
  assign n39 = taps[223:208]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n42 = {{16{n39[15]}}, n39}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n43 = $signed(32'b11111111111111111111111001101010) * (* src="rtl/fir.vhd:52.39" *) $signed(n42); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n44 = {{4{n43[31]}}, n43}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n45 = n38 + (* src="rtl/fir.vhd:52.20" *) n44;
  /*# rtl/fir.vhd:52:45 */
  assign n46 = taps[207:192]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n49 = {{16{n46[15]}}, n46}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n50 = $signed(32'b11111111111111111111111010100000) * (* src="rtl/fir.vhd:52.39" *) $signed(n49); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n51 = {{4{n50[31]}}, n50}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n52 = n45 + (* src="rtl/fir.vhd:52.20" *) n51;
  /*# rtl/fir.vhd:52:45 */
  assign n53 = taps[191:176]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n56 = {{16{n53[15]}}, n53}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n57 = $signed(32'b00000000000000000000001010011101) * (* src="rtl/fir.vhd:52.39" *) $signed(n56); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n58 = {{4{n57[31]}}, n57}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n59 = n52 + (* src="rtl/fir.vhd:52.20" *) n58;
  /*# rtl/fir.vhd:52:45 */
  assign n60 = taps[175:160]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n63 = {{16{n60[15]}}, n60}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n64 = $signed(32'b00000000000000000000101110010001) * (* src="rtl/fir.vhd:52.39" *) $signed(n63); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n65 = {{4{n64[31]}}, n64}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n66 = n59 + (* src="rtl/fir.vhd:52.20" *) n65;
  /*# rtl/fir.vhd:52:45 */
  assign n67 = taps[159:144]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n70 = {{16{n67[15]}}, n67}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n71 = $signed(32'b00000000000000000001011011010110) * (* src="rtl/fir.vhd:52.39" *) $signed(n70); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n72 = {{4{n71[31]}}, n71}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n73 = n66 + (* src="rtl/fir.vhd:52.20" *) n72;
  /*# rtl/fir.vhd:52:45 */
  assign n74 = taps[143:128]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n77 = {{16{n74[15]}}, n74}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n78 = $signed(32'b00000000000000000001111011001101) * (* src="rtl/fir.vhd:52.39" *) $signed(n77); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n79 = {{4{n78[31]}}, n78}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n80 = n73 + (* src="rtl/fir.vhd:52.20" *) n79;
  /*# rtl/fir.vhd:52:45 */
  assign n81 = taps[127:112]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n84 = {{16{n81[15]}}, n81}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n85 = $signed(32'b00000000000000000001111011001101) * (* src="rtl/fir.vhd:52.39" *) $signed(n84); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n86 = {{4{n85[31]}}, n85}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n87 = n80 + (* src="rtl/fir.vhd:52.20" *) n86;
  /*# rtl/fir.vhd:52:45 */
  assign n88 = taps[111:96]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n91 = {{16{n88[15]}}, n88}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n92 = $signed(32'b00000000000000000001011011010110) * (* src="rtl/fir.vhd:52.39" *) $signed(n91); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n93 = {{4{n92[31]}}, n92}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n94 = n87 + (* src="rtl/fir.vhd:52.20" *) n93;
  /*# rtl/fir.vhd:52:45 */
  assign n95 = taps[95:80]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n98 = {{16{n95[15]}}, n95}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n99 = $signed(32'b00000000000000000000101110010001) * (* src="rtl/fir.vhd:52.39" *) $signed(n98); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n100 = {{4{n99[31]}}, n99}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n101 = n94 + (* src="rtl/fir.vhd:52.20" *) n100;
  /*# rtl/fir.vhd:52:45 */
  assign n102 = taps[79:64]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n105 = {{16{n102[15]}}, n102}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n106 = $signed(32'b00000000000000000000001010011101) * (* src="rtl/fir.vhd:52.39" *) $signed(n105); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n107 = {{4{n106[31]}}, n106}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n108 = n101 + (* src="rtl/fir.vhd:52.20" *) n107;
  /*# rtl/fir.vhd:52:45 */
  assign n109 = taps[63:48]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n112 = {{16{n109[15]}}, n109}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n113 = $signed(32'b11111111111111111111111010100000) * (* src="rtl/fir.vhd:52.39" *) $signed(n112); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n114 = {{4{n113[31]}}, n113}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n115 = n108 + (* src="rtl/fir.vhd:52.20" *) n114;
  /*# rtl/fir.vhd:52:45 */
  assign n116 = taps[47:32]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n119 = {{16{n116[15]}}, n116}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n120 = $signed(32'b11111111111111111111111001101010) * (* src="rtl/fir.vhd:52.39" *) $signed(n119); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n121 = {{4{n120[31]}}, n120}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n122 = n115 + (* src="rtl/fir.vhd:52.20" *) n121;
  /*# rtl/fir.vhd:52:45 */
  assign n123 = taps[31:16]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n126 = {{16{n123[15]}}, n123}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n127 = $signed(32'b11111111111111111111111101001111) * (* src="rtl/fir.vhd:52.39" *) $signed(n126); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n128 = {{4{n127[31]}}, n127}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n129 = n122 + (* src="rtl/fir.vhd:52.20" *) n128;
  /*# rtl/fir.vhd:52:45 */
  assign n130 = taps[15:0]; // extract
  /*# rtl/fir.vhd:52:39 */
  assign n133 = {{16{n130[15]}}, n130}; // sext
  /*# rtl/fir.vhd:52:39 */
  assign n134 = $signed(32'b11111111111111111111111111010110) * (* src="rtl/fir.vhd:52.39" *) $signed(n133); // smul
  /*# rtl/fir.vhd:52:22 */
  assign n135 = {{4{n134[31]}}, n134}; // sext
  /*# rtl/fir.vhd:52:20 */
  assign n136 = n129 + (* src="rtl/fir.vhd:52.20" *) n135;
  /*# rtl/fir.vhd:56:18 */
  assign n138 = $signed(n136) >>> (* src="rtl/fir.vhd:56.18" *) 31'b0000000000000000000000000001111;
  /*# rtl/fir.vhd:57:18 */
  assign n140 = $signed(n138) > (* src="rtl/fir.vhd:57.18" *) $signed(36'b000000000000000000000111111111111111);
  /*# rtl/fir.vhd:59:21 */
  assign n142 = $signed(n138) < (* src="rtl/fir.vhd:59.21" *) $signed(36'b111111111111111111111000000000000000);
  /*# rtl/fir.vhd:62:17 */
  assign n143 = n138[15:0];  // trunc
  /*# rtl/fir.vhd:59:7 */
  assign n145 = n142 ? (* src="rtl/fir.vhd:59.7" *) 16'b1000000000000000 : n143;
  /*# rtl/fir.vhd:57:7 */
  assign n147 = n140 ? (* src="rtl/fir.vhd:57.7" *) 16'b0111111111111111 : n145;
  /*# rtl/fir.vhd:42:5 */
  assign n149 = {din, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22};
  /*# rtl/fir.vhd:42:5 */
  (* src="rtl/fir.vhd:42.5" *) always @(posedge clk)
    n154 <= n147;
  (* src="rtl/fir.vhd:42.5" *) initial
    n154 = 16'b0000000000000000;
  /*# rtl/fir.vhd:42:5 */
  (* src="rtl/fir.vhd:42.5" *) always @(posedge clk)
    n155 <= n149;
  (* src="rtl/fir.vhd:42.5" *) initial
    n155 = 256'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
endmodule

