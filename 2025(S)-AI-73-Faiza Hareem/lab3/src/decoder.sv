module decoder (
    input  logic [2:0] a,      
    input  logic       cout,   
    input  logic [2:0] sel,    
    output logic [6:0] seg,     
    output logic [7:0] AN      
);


    Decoder1 d1 (
        .a    (a),      
        .cout (cout),   
        .seg  (seg)     
    );


    decoder2 d2 (
        .sel (sel),     
        .AN  (AN)      
    );

endmodule


