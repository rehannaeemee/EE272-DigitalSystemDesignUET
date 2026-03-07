module top_decoder (
    input  logic [2:0] A,       
    input  logic [2:0] B,       
    input  logic       Cin,     
    input  logic [2:0] sel,     
    output logic [2:0] sum,     
    output logic       Cout,   
    output logic [6:0] seg,     
    output logic [7:0] AN       
);

    // Instantiate Ripplecarry
    Ripplecarry rc (
        .A    (A),
        .B    (B),
        .Cin  (Cin),
        .Cout (Cout),
        .sum  (sum)
    );

    // Instantiate decoder
    decoder md (
        .a    (sum),   
        .cout (Cout),  
        .sel  (sel),   
        .seg  (seg),   
        .AN   (AN)     
    );

endmodule
