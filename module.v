module Encrypt(
    input [63:0]  plaintext  ,
    input [63:0]  secretKey  ,
    output [63:0] ciphertext 
);
    wire [63:0] rs[0:10];
    wire [63:0] rk[0:10];
    assign rk[0] = secretKey;

    AddRoundKey ark(plaintext,secretKey,rs[0]);

    NextKey nk1(rk[0],rk[1]);
    Round r1(rs[0],rk[1],rs[1]);

    NextKey nk2(rk[1],rk[2]);
    Round r2(rs[1],rk[2],rs[2]);

    NextKey nk3(rk[2],rk[3]);
    Round r3(rs[2],rk[3],rs[3]);

    NextKey nk4(rk[3],rk[4]);
    Round r4(rs[3],rk[4],rs[4]);

    NextKey nk5(rk[4],rk[5]);
    Round r5(rs[4],rk[5],rs[5]);

    NextKey nk6(rk[5],rk[6]);
    Round r6(rs[5],rk[6],rs[6]);

    NextKey nk7(rk[6],rk[7]);
    Round r7(rs[6],rk[7],rs[7]);

    NextKey nk8(rk[7],rk[8]);
    Round r8(rs[7],rk[8],rs[8]);

    NextKey nk9(rk[8],rk[9]);
    Round r9(rs[8],rk[9],rs[9]);

    NextKey nk10(rk[9],rk[10]);
    Round r10(rs[9],rk[10],rs[10]);
    
    assign ciphertext = rs[10];
endmodule

module Round(
    input  [63:0] currentState ,
    input  [63:0] roundKey    ,
    output [63:0] nextState    
);
    wire [63:0] sb1;
    wire [63:0] sr1;

    SBox s1 (currentState[3:0],sb1[3:0]);
    SBox s2 (currentState[7:4],sb1[7:4]);
    SBox s3 (currentState[11:8],sb1[11:8]);
    SBox s4 (currentState[15:12],sb1[15:12]);
    SBox s5 (currentState[19:16],sb1[19:16]);
    SBox s6 (currentState[23:20],sb1[23:20]);
    SBox s7 (currentState[27:24],sb1[27:24]);
    SBox s8 (currentState[31:28],sb1[31:28]);
    SBox s9 (currentState[35:32],sb1[35:32]);
    SBox s10(currentState[39:36],sb1[39:36]);
    SBox s11(currentState[43:40],sb1[43:40]);
    SBox s12(currentState[47:44],sb1[47:44]);
    SBox s13(currentState[51:48],sb1[51:48]);
    SBox s14(currentState[55:52],sb1[55:52]);
    SBox s15(currentState[59:56],sb1[59:56]);
    SBox s16(currentState[63:60],sb1[63:60]);

    ShiftRows sr2 (sb1,sr1);
    AddRoundKey ar (sr1,roundKey,nextState);
endmodule

module SBox(
    input [3:0]in ,
    output [3:0]out
);
    assign out[0] = ((~in[3])&(~in[1])&in[0]) | ((~in[0]) & in[2]) | (in[1] & in[2] & in[3]) | ((~in[0]) & in[1] & in[3]);
    assign out[1] = ((~in[2]) & (~in[1])) | ((~in[1]) & in[0]) | ((~in[3]) & (~in[0]) & in[2] & in[1]) | ((~in[2]) & (~in[0]) & in[3] & in[1]);
    assign out[2] = ((~in[3])&(~in[1])&(~in[0])) | ((in[3])&(~in[1])&in[2]) | ((in[3])&(~in[2])&in[1]) | ((~in[2]) & (~in[3]) & in[0] & in[1]) | ((~in[3]) & (~in[0]) & in[1] & in[2]);
    assign out[3] = ((~in[3])&(~in[0])&in[2]) | ((~in[3])&(in[1])&in[2]) | (in[0] & in[2] & in[3]) | (in[1] & in[0] & in[3]) | ((~in[2]) & (~in[3]) & in[0] & (~in[1])) | ((~in[2]) & (~in[0]) & in[3] & (~in[1]));
endmodule

module NextKey(
    input  [63:0] currentKey,
    output [63:0] nextKey
);
    assign nextKey = {currentKey[59:0],currentKey[63:60]};
endmodule

module ShiftRows(
    input  [63:0] currentState ,
    output [63:0] nextState    
);
    assign nextState[15:0] = currentState[15:0];
    assign nextState[19:16] = currentState[31:28];
    assign nextState[23:20] = currentState[19:16];
    assign nextState[27:24] = currentState[23:20];
    assign nextState[31:28] = currentState[27:24];
    assign nextState[35:32] = currentState[43:40];
    assign nextState[39:36] = currentState[47:44];
    assign nextState[43:40] = currentState[35:32];
    assign nextState[47:44] = currentState[39:36];
    assign nextState[51:48] = currentState[55:52];
    assign nextState[55:52] = currentState[59:56];
    assign nextState[59:56] = currentState[63:60];
    assign nextState[63:60] = currentState[51:48];
endmodule

module AddRoundKey(
    input  [63:0] currentState ,
    input  [63:0] roundKey     ,
    output [63:0] nextState    
);
    assign nextState = currentState ^ roundKey;

endmodule
