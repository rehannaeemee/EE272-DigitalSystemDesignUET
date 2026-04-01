module decoder_tb;

logic [2:0] a;
logic [2:0] b;
logic       c_in;
logic [2:0] sel;

logic [6:0] seg;
logic [7:0] an;

top_decoder MEA(
    .A(a),
    .B(b),
    .Cin(c_in),
    .sel(sel),
    .seg(seg),
    .AN(an)
);

initial begin

$display("a\tb\tc_in\tresult(seg)\tan");

a = 2; 
b = 3; 
c_in = 0; 
sel = 7;

#10;

$display("%b\t%b\t%b\t%b\t%b", a ,b ,c_in, seg, an);

if(seg != 15'b0010010)
    $display("ERROR: seg_output_incorrect");
else
    $display("PASS: seg_output_correct");

if(an != 8'b01111111)
    $display("ERROR: an_output_incorrect");
else
    $display("PASS: an_output_correct");

// $display("Now try other input combinations.");

a = 7; 
b = 8; 
c_in = 1; 
sel = 7;

#10;

$display("%b\t%b\t%b\t%b\t%b", a ,b ,c_in, seg, an);

if(seg != 15'b0111000)
    $display("ERROR: seg_output_incorrect");
else
    $display("PASS: seg_output_correct");

if(an != 8'b01111111)
    $display("ERROR: an_output_incorrect");
else
    $display("PASS: an_output_correct");


end
endmodule
