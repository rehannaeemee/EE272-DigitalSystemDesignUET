module Ripplecarry_tb;

logic [2:0] a1;
logic [2:0] b1;
logic cin1;
logic [2:0]sum1;
logic cout1;

// DUT
Ripplecarry MEA (
    .A(a1),
    .B(b1),
    .Cin(cin1),
    .sum(sum1),
    .Cout(cout1)
);

initial 
begin

    a1 = 3'b000; b1 = 3'b000; cin1 = 0; #10;
    a1 = 3'b001; b1 = 3'b010; cin1 = 0; #10;
    a1 = 3'b011; b1 = 3'b001; cin1 = 1; #10;
    a1 = 3'b101; b1 = 3'b010; cin1 = 0; #10;
    a1 = 3'b111; b1 = 3'b111; cin1 = 0; #10;
    a1 = 3'b111; b1 = 3'b111; cin1 = 1; #10;

    $stop;
end

endmodule
