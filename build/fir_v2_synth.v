module fir
  (input  clk,
   input  [15:0] din,
   output [15:0] dout);
  (* src="rtl/fir.vhd:40.10" *) reg [255:0] taps;
  (* src="rtl/fir.vhd:41.10" *) reg [511:0] prod;
  (* src="rtl/fir.vhd:42.10" *) reg [263:0] s1;
  (* src="rtl/fir.vhd:43.10" *) reg [135:0] s2;
  (* src="rtl/fir.vhd:44.10" *) reg [69:0] s3;
  (* src="rtl/fir.vhd:45.10" *) reg [35:0] s4;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n12;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n13;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n14;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n15;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n16;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n17;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n18;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n19;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n20;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n21;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n22;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n23;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n24;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n25;
  (* src="rtl/fir.vhd:54.24" *) wire [15:0] n26;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n27;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n30;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n31;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n32;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n35;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n36;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n37;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n40;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n41;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n42;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n45;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n46;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n47;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n50;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n51;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n52;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n55;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n56;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n57;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n60;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n61;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n62;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n65;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n66;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n67;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n70;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n71;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n72;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n75;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n76;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n77;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n80;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n81;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n82;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n85;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n86;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n87;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n90;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n91;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n92;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n95;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n96;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n97;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n100;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n101;
  (* src="rtl/fir.vhd:59.36" *) wire [15:0] n102;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n105;
  (* src="rtl/fir.vhd:59.30" *) wire [31:0] n106;
  (* src="rtl/fir.vhd:64.29" *) wire [31:0] n107;
  (* src="rtl/fir.vhd:64.18" *) wire [32:0] n108;
  (* src="rtl/fir.vhd:64.53" *) wire [31:0] n109;
  (* src="rtl/fir.vhd:64.42" *) wire [32:0] n110;
  (* src="rtl/fir.vhd:64.40" *) wire [32:0] n111;
  (* src="rtl/fir.vhd:64.29" *) wire [31:0] n112;
  (* src="rtl/fir.vhd:64.18" *) wire [32:0] n113;
  (* src="rtl/fir.vhd:64.53" *) wire [31:0] n114;
  (* src="rtl/fir.vhd:64.42" *) wire [32:0] n115;
  (* src="rtl/fir.vhd:64.40" *) wire [32:0] n116;
  (* src="rtl/fir.vhd:64.29" *) wire [31:0] n117;
  (* src="rtl/fir.vhd:64.18" *) wire [32:0] n118;
  (* src="rtl/fir.vhd:64.53" *) wire [31:0] n119;
  (* src="rtl/fir.vhd:64.42" *) wire [32:0] n120;
  (* src="rtl/fir.vhd:64.40" *) wire [32:0] n121;
  (* src="rtl/fir.vhd:64.29" *) wire [31:0] n122;
  (* src="rtl/fir.vhd:64.18" *) wire [32:0] n123;
  (* src="rtl/fir.vhd:64.53" *) wire [31:0] n124;
  (* src="rtl/fir.vhd:64.42" *) wire [32:0] n125;
  (* src="rtl/fir.vhd:64.40" *) wire [32:0] n126;
  (* src="rtl/fir.vhd:64.29" *) wire [31:0] n127;
  (* src="rtl/fir.vhd:64.18" *) wire [32:0] n128;
  (* src="rtl/fir.vhd:64.53" *) wire [31:0] n129;
  (* src="rtl/fir.vhd:64.42" *) wire [32:0] n130;
  (* src="rtl/fir.vhd:64.40" *) wire [32:0] n131;
  (* src="rtl/fir.vhd:64.29" *) wire [31:0] n132;
  (* src="rtl/fir.vhd:64.18" *) wire [32:0] n133;
  (* src="rtl/fir.vhd:64.53" *) wire [31:0] n134;
  (* src="rtl/fir.vhd:64.42" *) wire [32:0] n135;
  (* src="rtl/fir.vhd:64.40" *) wire [32:0] n136;
  (* src="rtl/fir.vhd:64.29" *) wire [31:0] n137;
  (* src="rtl/fir.vhd:64.18" *) wire [32:0] n138;
  (* src="rtl/fir.vhd:64.53" *) wire [31:0] n139;
  (* src="rtl/fir.vhd:64.42" *) wire [32:0] n140;
  (* src="rtl/fir.vhd:64.40" *) wire [32:0] n141;
  (* src="rtl/fir.vhd:64.29" *) wire [31:0] n142;
  (* src="rtl/fir.vhd:64.18" *) wire [32:0] n143;
  (* src="rtl/fir.vhd:64.53" *) wire [31:0] n144;
  (* src="rtl/fir.vhd:64.42" *) wire [32:0] n145;
  (* src="rtl/fir.vhd:64.40" *) wire [32:0] n146;
  (* src="rtl/fir.vhd:69.27" *) wire [32:0] n147;
  (* src="rtl/fir.vhd:69.18" *) wire [33:0] n148;
  (* src="rtl/fir.vhd:69.49" *) wire [32:0] n149;
  (* src="rtl/fir.vhd:69.40" *) wire [33:0] n150;
  (* src="rtl/fir.vhd:69.38" *) wire [33:0] n151;
  (* src="rtl/fir.vhd:69.27" *) wire [32:0] n152;
  (* src="rtl/fir.vhd:69.18" *) wire [33:0] n153;
  (* src="rtl/fir.vhd:69.49" *) wire [32:0] n154;
  (* src="rtl/fir.vhd:69.40" *) wire [33:0] n155;
  (* src="rtl/fir.vhd:69.38" *) wire [33:0] n156;
  (* src="rtl/fir.vhd:69.27" *) wire [32:0] n157;
  (* src="rtl/fir.vhd:69.18" *) wire [33:0] n158;
  (* src="rtl/fir.vhd:69.49" *) wire [32:0] n159;
  (* src="rtl/fir.vhd:69.40" *) wire [33:0] n160;
  (* src="rtl/fir.vhd:69.38" *) wire [33:0] n161;
  (* src="rtl/fir.vhd:69.27" *) wire [32:0] n162;
  (* src="rtl/fir.vhd:69.18" *) wire [33:0] n163;
  (* src="rtl/fir.vhd:69.49" *) wire [32:0] n164;
  (* src="rtl/fir.vhd:69.40" *) wire [33:0] n165;
  (* src="rtl/fir.vhd:69.38" *) wire [33:0] n166;
  (* src="rtl/fir.vhd:74.27" *) wire [33:0] n167;
  (* src="rtl/fir.vhd:74.18" *) wire [34:0] n168;
  (* src="rtl/fir.vhd:74.49" *) wire [33:0] n169;
  (* src="rtl/fir.vhd:74.40" *) wire [34:0] n170;
  (* src="rtl/fir.vhd:74.38" *) wire [34:0] n171;
  (* src="rtl/fir.vhd:74.27" *) wire [33:0] n172;
  (* src="rtl/fir.vhd:74.18" *) wire [34:0] n173;
  (* src="rtl/fir.vhd:74.49" *) wire [33:0] n174;
  (* src="rtl/fir.vhd:74.40" *) wire [34:0] n175;
  (* src="rtl/fir.vhd:74.38" *) wire [34:0] n176;
  (* src="rtl/fir.vhd:78.22" *) wire [34:0] n177;
  (* src="rtl/fir.vhd:78.13" *) wire [35:0] n178;
  (* src="rtl/fir.vhd:78.42" *) wire [34:0] n179;
  (* src="rtl/fir.vhd:78.33" *) wire [35:0] n180;
  (* src="rtl/fir.vhd:78.31" *) wire [35:0] n181;
  (* src="rtl/fir.vhd:81.18" *) wire [35:0] n183;
  (* src="rtl/fir.vhd:82.18" *) wire n185;
  (* src="rtl/fir.vhd:84.21" *) wire n187;
  (* src="rtl/fir.vhd:87.17" *) wire [15:0] n188;
  (* src="rtl/fir.vhd:84.7" *) wire [15:0] n190;
  (* src="rtl/fir.vhd:82.7" *) wire [15:0] n192;
  (* src="rtl/fir.vhd:50.5" *) wire [255:0] n194;
  (* src="rtl/fir.vhd:50.5" *) wire [511:0] n196;
  (* src="rtl/fir.vhd:50.5" *) wire [263:0] n198;
  (* src="rtl/fir.vhd:50.5" *) wire [135:0] n200;
  (* src="rtl/fir.vhd:50.5" *) wire [69:0] n202;
  (* src="rtl/fir.vhd:50.5" *) reg [15:0] n207;
  (* src="rtl/fir.vhd:50.5" *) reg [255:0] n208;
  (* src="rtl/fir.vhd:50.5" *) reg [511:0] n209;
  (* src="rtl/fir.vhd:50.5" *) reg [263:0] n210;
  (* src="rtl/fir.vhd:50.5" *) reg [135:0] n211;
  (* src="rtl/fir.vhd:50.5" *) reg [69:0] n212;
  (* src="rtl/fir.vhd:50.5" *) reg [35:0] n213;
  assign dout = n207; //(module output)
  /*# rtl/fir.vhd:40:10 */
  (* src="rtl/fir.vhd:40.10" *) always @*
    taps = n208; // (isignal)
  (* src="rtl/fir.vhd:40.10" *) initial
    taps = 256'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:41:10 */
  (* src="rtl/fir.vhd:41.10" *) always @*
    prod = n209; // (isignal)
  (* src="rtl/fir.vhd:41.10" *) initial
    prod = 512'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:42:10 */
  (* src="rtl/fir.vhd:42.10" *) always @*
    s1 = n210; // (isignal)
  (* src="rtl/fir.vhd:42.10" *) initial
    s1 = 264'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:43:10 */
  (* src="rtl/fir.vhd:43.10" *) always @*
    s2 = n211; // (isignal)
  (* src="rtl/fir.vhd:43.10" *) initial
    s2 = 136'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:44:10 */
  (* src="rtl/fir.vhd:44.10" *) always @*
    s3 = n212; // (isignal)
  (* src="rtl/fir.vhd:44.10" *) initial
    s3 = 70'b0000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:45:10 */
  (* src="rtl/fir.vhd:45.10" *) always @*
    s4 = n213; // (isignal)
  (* src="rtl/fir.vhd:45.10" *) initial
    s4 = 36'b000000000000000000000000000000000000;
  /*# rtl/fir.vhd:54:24 */
  assign n12 = taps[255:240]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n13 = taps[239:224]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n14 = taps[223:208]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n15 = taps[207:192]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n16 = taps[191:176]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n17 = taps[175:160]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n18 = taps[159:144]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n19 = taps[143:128]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n20 = taps[127:112]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n21 = taps[111:96]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n22 = taps[95:80]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n23 = taps[79:64]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n24 = taps[63:48]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n25 = taps[47:32]; // extract
  /*# rtl/fir.vhd:54:24 */
  assign n26 = taps[31:16]; // extract
  /*# rtl/fir.vhd:59:36 */
  assign n27 = taps[255:240]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n30 = {{16{n27[15]}}, n27}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n31 = $signed(32'b11111111111111111111111111010110) * (* src="rtl/fir.vhd:59.30" *) $signed(n30); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n32 = taps[239:224]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n35 = {{16{n32[15]}}, n32}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n36 = $signed(32'b11111111111111111111111101001111) * (* src="rtl/fir.vhd:59.30" *) $signed(n35); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n37 = taps[223:208]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n40 = {{16{n37[15]}}, n37}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n41 = $signed(32'b11111111111111111111111001101010) * (* src="rtl/fir.vhd:59.30" *) $signed(n40); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n42 = taps[207:192]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n45 = {{16{n42[15]}}, n42}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n46 = $signed(32'b11111111111111111111111010100000) * (* src="rtl/fir.vhd:59.30" *) $signed(n45); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n47 = taps[191:176]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n50 = {{16{n47[15]}}, n47}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n51 = $signed(32'b00000000000000000000001010011101) * (* src="rtl/fir.vhd:59.30" *) $signed(n50); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n52 = taps[175:160]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n55 = {{16{n52[15]}}, n52}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n56 = $signed(32'b00000000000000000000101110010001) * (* src="rtl/fir.vhd:59.30" *) $signed(n55); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n57 = taps[159:144]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n60 = {{16{n57[15]}}, n57}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n61 = $signed(32'b00000000000000000001011011010110) * (* src="rtl/fir.vhd:59.30" *) $signed(n60); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n62 = taps[143:128]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n65 = {{16{n62[15]}}, n62}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n66 = $signed(32'b00000000000000000001111011001101) * (* src="rtl/fir.vhd:59.30" *) $signed(n65); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n67 = taps[127:112]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n70 = {{16{n67[15]}}, n67}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n71 = $signed(32'b00000000000000000001111011001101) * (* src="rtl/fir.vhd:59.30" *) $signed(n70); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n72 = taps[111:96]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n75 = {{16{n72[15]}}, n72}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n76 = $signed(32'b00000000000000000001011011010110) * (* src="rtl/fir.vhd:59.30" *) $signed(n75); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n77 = taps[95:80]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n80 = {{16{n77[15]}}, n77}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n81 = $signed(32'b00000000000000000000101110010001) * (* src="rtl/fir.vhd:59.30" *) $signed(n80); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n82 = taps[79:64]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n85 = {{16{n82[15]}}, n82}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n86 = $signed(32'b00000000000000000000001010011101) * (* src="rtl/fir.vhd:59.30" *) $signed(n85); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n87 = taps[63:48]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n90 = {{16{n87[15]}}, n87}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n91 = $signed(32'b11111111111111111111111010100000) * (* src="rtl/fir.vhd:59.30" *) $signed(n90); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n92 = taps[47:32]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n95 = {{16{n92[15]}}, n92}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n96 = $signed(32'b11111111111111111111111001101010) * (* src="rtl/fir.vhd:59.30" *) $signed(n95); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n97 = taps[31:16]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n100 = {{16{n97[15]}}, n97}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n101 = $signed(32'b11111111111111111111111101001111) * (* src="rtl/fir.vhd:59.30" *) $signed(n100); // smul
  /*# rtl/fir.vhd:59:36 */
  assign n102 = taps[15:0]; // extract
  /*# rtl/fir.vhd:59:30 */
  assign n105 = {{16{n102[15]}}, n102}; // sext
  /*# rtl/fir.vhd:59:30 */
  assign n106 = $signed(32'b11111111111111111111111111010110) * (* src="rtl/fir.vhd:59.30" *) $signed(n105); // smul
  /*# rtl/fir.vhd:64:29 */
  assign n107 = prod[511:480]; // extract
  /*# rtl/fir.vhd:64:18 */
  assign n108 = {{1{n107[31]}}, n107}; // sext
  /*# rtl/fir.vhd:64:53 */
  assign n109 = prod[479:448]; // extract
  /*# rtl/fir.vhd:64:42 */
  assign n110 = {{1{n109[31]}}, n109}; // sext
  /*# rtl/fir.vhd:64:40 */
  assign n111 = n108 + (* src="rtl/fir.vhd:64.40" *) n110;
  /*# rtl/fir.vhd:64:29 */
  assign n112 = prod[447:416]; // extract
  /*# rtl/fir.vhd:64:18 */
  assign n113 = {{1{n112[31]}}, n112}; // sext
  /*# rtl/fir.vhd:64:53 */
  assign n114 = prod[415:384]; // extract
  /*# rtl/fir.vhd:64:42 */
  assign n115 = {{1{n114[31]}}, n114}; // sext
  /*# rtl/fir.vhd:64:40 */
  assign n116 = n113 + (* src="rtl/fir.vhd:64.40" *) n115;
  /*# rtl/fir.vhd:64:29 */
  assign n117 = prod[383:352]; // extract
  /*# rtl/fir.vhd:64:18 */
  assign n118 = {{1{n117[31]}}, n117}; // sext
  /*# rtl/fir.vhd:64:53 */
  assign n119 = prod[351:320]; // extract
  /*# rtl/fir.vhd:64:42 */
  assign n120 = {{1{n119[31]}}, n119}; // sext
  /*# rtl/fir.vhd:64:40 */
  assign n121 = n118 + (* src="rtl/fir.vhd:64.40" *) n120;
  /*# rtl/fir.vhd:64:29 */
  assign n122 = prod[319:288]; // extract
  /*# rtl/fir.vhd:64:18 */
  assign n123 = {{1{n122[31]}}, n122}; // sext
  /*# rtl/fir.vhd:64:53 */
  assign n124 = prod[287:256]; // extract
  /*# rtl/fir.vhd:64:42 */
  assign n125 = {{1{n124[31]}}, n124}; // sext
  /*# rtl/fir.vhd:64:40 */
  assign n126 = n123 + (* src="rtl/fir.vhd:64.40" *) n125;
  /*# rtl/fir.vhd:64:29 */
  assign n127 = prod[255:224]; // extract
  /*# rtl/fir.vhd:64:18 */
  assign n128 = {{1{n127[31]}}, n127}; // sext
  /*# rtl/fir.vhd:64:53 */
  assign n129 = prod[223:192]; // extract
  /*# rtl/fir.vhd:64:42 */
  assign n130 = {{1{n129[31]}}, n129}; // sext
  /*# rtl/fir.vhd:64:40 */
  assign n131 = n128 + (* src="rtl/fir.vhd:64.40" *) n130;
  /*# rtl/fir.vhd:64:29 */
  assign n132 = prod[191:160]; // extract
  /*# rtl/fir.vhd:64:18 */
  assign n133 = {{1{n132[31]}}, n132}; // sext
  /*# rtl/fir.vhd:64:53 */
  assign n134 = prod[159:128]; // extract
  /*# rtl/fir.vhd:64:42 */
  assign n135 = {{1{n134[31]}}, n134}; // sext
  /*# rtl/fir.vhd:64:40 */
  assign n136 = n133 + (* src="rtl/fir.vhd:64.40" *) n135;
  /*# rtl/fir.vhd:64:29 */
  assign n137 = prod[127:96]; // extract
  /*# rtl/fir.vhd:64:18 */
  assign n138 = {{1{n137[31]}}, n137}; // sext
  /*# rtl/fir.vhd:64:53 */
  assign n139 = prod[95:64]; // extract
  /*# rtl/fir.vhd:64:42 */
  assign n140 = {{1{n139[31]}}, n139}; // sext
  /*# rtl/fir.vhd:64:40 */
  assign n141 = n138 + (* src="rtl/fir.vhd:64.40" *) n140;
  /*# rtl/fir.vhd:64:29 */
  assign n142 = prod[63:32]; // extract
  /*# rtl/fir.vhd:64:18 */
  assign n143 = {{1{n142[31]}}, n142}; // sext
  /*# rtl/fir.vhd:64:53 */
  assign n144 = prod[31:0]; // extract
  /*# rtl/fir.vhd:64:42 */
  assign n145 = {{1{n144[31]}}, n144}; // sext
  /*# rtl/fir.vhd:64:40 */
  assign n146 = n143 + (* src="rtl/fir.vhd:64.40" *) n145;
  /*# rtl/fir.vhd:69:27 */
  assign n147 = s1[263:231]; // extract
  /*# rtl/fir.vhd:69:18 */
  assign n148 = {{1{n147[32]}}, n147}; // sext
  /*# rtl/fir.vhd:69:49 */
  assign n149 = s1[230:198]; // extract
  /*# rtl/fir.vhd:69:40 */
  assign n150 = {{1{n149[32]}}, n149}; // sext
  /*# rtl/fir.vhd:69:38 */
  assign n151 = n148 + (* src="rtl/fir.vhd:69.38" *) n150;
  /*# rtl/fir.vhd:69:27 */
  assign n152 = s1[197:165]; // extract
  /*# rtl/fir.vhd:69:18 */
  assign n153 = {{1{n152[32]}}, n152}; // sext
  /*# rtl/fir.vhd:69:49 */
  assign n154 = s1[164:132]; // extract
  /*# rtl/fir.vhd:69:40 */
  assign n155 = {{1{n154[32]}}, n154}; // sext
  /*# rtl/fir.vhd:69:38 */
  assign n156 = n153 + (* src="rtl/fir.vhd:69.38" *) n155;
  /*# rtl/fir.vhd:69:27 */
  assign n157 = s1[131:99]; // extract
  /*# rtl/fir.vhd:69:18 */
  assign n158 = {{1{n157[32]}}, n157}; // sext
  /*# rtl/fir.vhd:69:49 */
  assign n159 = s1[98:66]; // extract
  /*# rtl/fir.vhd:69:40 */
  assign n160 = {{1{n159[32]}}, n159}; // sext
  /*# rtl/fir.vhd:69:38 */
  assign n161 = n158 + (* src="rtl/fir.vhd:69.38" *) n160;
  /*# rtl/fir.vhd:69:27 */
  assign n162 = s1[65:33]; // extract
  /*# rtl/fir.vhd:69:18 */
  assign n163 = {{1{n162[32]}}, n162}; // sext
  /*# rtl/fir.vhd:69:49 */
  assign n164 = s1[32:0]; // extract
  /*# rtl/fir.vhd:69:40 */
  assign n165 = {{1{n164[32]}}, n164}; // sext
  /*# rtl/fir.vhd:69:38 */
  assign n166 = n163 + (* src="rtl/fir.vhd:69.38" *) n165;
  /*# rtl/fir.vhd:74:27 */
  assign n167 = s2[135:102]; // extract
  /*# rtl/fir.vhd:74:18 */
  assign n168 = {{1{n167[33]}}, n167}; // sext
  /*# rtl/fir.vhd:74:49 */
  assign n169 = s2[101:68]; // extract
  /*# rtl/fir.vhd:74:40 */
  assign n170 = {{1{n169[33]}}, n169}; // sext
  /*# rtl/fir.vhd:74:38 */
  assign n171 = n168 + (* src="rtl/fir.vhd:74.38" *) n170;
  /*# rtl/fir.vhd:74:27 */
  assign n172 = s2[67:34]; // extract
  /*# rtl/fir.vhd:74:18 */
  assign n173 = {{1{n172[33]}}, n172}; // sext
  /*# rtl/fir.vhd:74:49 */
  assign n174 = s2[33:0]; // extract
  /*# rtl/fir.vhd:74:40 */
  assign n175 = {{1{n174[33]}}, n174}; // sext
  /*# rtl/fir.vhd:74:38 */
  assign n176 = n173 + (* src="rtl/fir.vhd:74.38" *) n175;
  /*# rtl/fir.vhd:78:22 */
  assign n177 = s3[69:35]; // extract
  /*# rtl/fir.vhd:78:13 */
  assign n178 = {{1{n177[34]}}, n177}; // sext
  /*# rtl/fir.vhd:78:42 */
  assign n179 = s3[34:0]; // extract
  /*# rtl/fir.vhd:78:33 */
  assign n180 = {{1{n179[34]}}, n179}; // sext
  /*# rtl/fir.vhd:78:31 */
  assign n181 = n178 + (* src="rtl/fir.vhd:78.31" *) n180;
  /*# rtl/fir.vhd:81:18 */
  assign n183 = $signed(s4) >>> (* src="rtl/fir.vhd:81.18" *) 31'b0000000000000000000000000001111;
  /*# rtl/fir.vhd:82:18 */
  assign n185 = $signed(n183) > (* src="rtl/fir.vhd:82.18" *) $signed(36'b000000000000000000000111111111111111);
  /*# rtl/fir.vhd:84:21 */
  assign n187 = $signed(n183) < (* src="rtl/fir.vhd:84.21" *) $signed(36'b111111111111111111111000000000000000);
  /*# rtl/fir.vhd:87:17 */
  assign n188 = n183[15:0];  // trunc
  /*# rtl/fir.vhd:84:7 */
  assign n190 = n187 ? (* src="rtl/fir.vhd:84.7" *) 16'b1000000000000000 : n188;
  /*# rtl/fir.vhd:82:7 */
  assign n192 = n185 ? (* src="rtl/fir.vhd:82.7" *) 16'b0111111111111111 : n190;
  /*# rtl/fir.vhd:50:5 */
  assign n194 = {din, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26};
  /*# rtl/fir.vhd:50:5 */
  assign n196 = {n31, n36, n41, n46, n51, n56, n61, n66, n71, n76, n81, n86, n91, n96, n101, n106};
  /*# rtl/fir.vhd:50:5 */
  assign n198 = {n111, n116, n121, n126, n131, n136, n141, n146};
  /*# rtl/fir.vhd:50:5 */
  assign n200 = {n151, n156, n161, n166};
  /*# rtl/fir.vhd:50:5 */
  assign n202 = {n171, n176};
  /*# rtl/fir.vhd:50:5 */
  (* src="rtl/fir.vhd:50.5" *) always @(posedge clk)
    n207 <= n192;
  (* src="rtl/fir.vhd:50.5" *) initial
    n207 = 16'b0000000000000000;
  /*# rtl/fir.vhd:50:5 */
  (* src="rtl/fir.vhd:50.5" *) always @(posedge clk)
    n208 <= n194;
  (* src="rtl/fir.vhd:50.5" *) initial
    n208 = 256'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:50:5 */
  (* src="rtl/fir.vhd:50.5" *) always @(posedge clk)
    n209 <= n196;
  (* src="rtl/fir.vhd:50.5" *) initial
    n209 = 512'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:50:5 */
  (* src="rtl/fir.vhd:50.5" *) always @(posedge clk)
    n210 <= n198;
  (* src="rtl/fir.vhd:50.5" *) initial
    n210 = 264'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:50:5 */
  (* src="rtl/fir.vhd:50.5" *) always @(posedge clk)
    n211 <= n200;
  (* src="rtl/fir.vhd:50.5" *) initial
    n211 = 136'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:50:5 */
  (* src="rtl/fir.vhd:50.5" *) always @(posedge clk)
    n212 <= n202;
  (* src="rtl/fir.vhd:50.5" *) initial
    n212 = 70'b0000000000000000000000000000000000000000000000000000000000000000000000;
  /*# rtl/fir.vhd:50:5 */
  (* src="rtl/fir.vhd:50.5" *) always @(posedge clk)
    n213 <= n181;
  (* src="rtl/fir.vhd:50.5" *) initial
    n213 = 36'b000000000000000000000000000000000000;
endmodule

