module Ripplecarry
(
    input  logic [2:0]A,
    input  logic [2:0]B,
    input  logic Cin,
    output logic Cout,
    output logic [2:0]sum
);

logic c1,c2;

// LSB
FullAdder FA0 (
    .A(A[0]),
    .B(B[0]),
    .Cin(Cin),
    .sum(sum[0]),
    .Cout(c1)
);

// Bit 1
FullAdder FA1 (
    .A(A[1]),
    .B(B[1]),
    .Cin(c1),
    .sum(sum[1]),
    .Cout(c2)
);

// MSB
FullAdder FA2 (
    .A(A[2]),
    .B(B[2]),
    .Cin(c2),
    .sum(sum[2]),
    .Cout(Cout)
);

endmodule
