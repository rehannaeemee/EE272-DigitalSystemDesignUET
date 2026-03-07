module Decoder1
(
    input  logic [2:0] a,
    input  logic  cout,
    output logic [6:0] seg    
);

assign seg[6]= (~cout & ~a[2] & ~a[1] & ~a[0]) | (~cout & a[2] & ~a[1] & ~a[0] )  | (cout & ~a[2] & a[1] & a[0]); 
assign seg[5]= (~cout & a[2] & ~a[1] & a[0]) | (~cout & a[2] & a[1] & ~a[0] )  | (cout & ~a[2] & a[1] & a[0]) | (cout & a[2] & ~a[1] & ~a[0]) | (cout & a[2] & a[1] & ~a[0]) | (cout & a[2] & a[1] & a[0]);
assign seg[4]= (~cout & ~a[2] & a[1] & ~a[0]) | (cout & a[2] & ~a[1] & ~a[0] )  | (cout & a[2] & a[1] & ~a[0]) | (cout & a[2] & a[1] & a[0]);
assign seg[3]= (~cout & ~a[2] & ~a[1] & a[0]) | (~cout & a[2] & ~a[1] & ~a[0] )  |(~cout & a[2] & a[1] & a[0]) | (cout & ~a[2] & a[1] & ~a[0]) | (cout & a[2] & a[1] & a[0]);
assign seg[2]= (~cout & ~a[2] & ~a[1] & a[0]) | (~cout & ~a[2] & a[1] & a[0] )  | (~cout & a[2] & ~a[1] & ~a[0]) | (~cout & a[2] & ~a[1] & a[0]) | (cout & ~a[2] & ~a[1] & a[0]);
assign seg[1]= (~cout & ~a[2] & ~a[1] & a[0]) | (~cout & ~a[2] & a[1] & ~a[0] )  | (~cout & ~a[2] & a[1] & a[0]) | (~cout & a[2] & a[1] & a[0]) | (cout & a[2] & ~a[1] & a[0]);
assign seg[0]= (~cout & ~a[2] & ~a[1] & ~a[0])  | (~cout & ~a[2] & ~a[1] & a[0]) | (~cout & a[2] & a[1] & a[0]) | (cout & a[2] & ~a[1] & ~a[0]);

endmodule