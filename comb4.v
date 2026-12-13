
module comb4 (
    input  a, b, c, d,
    input [9:0] sel,
    output reg y
); 
reg a_t, b_t, c_t, d_t;
wire y_t = (a_t&b_t) | (c_t&d_t);

always @(*) begin
    a_t = (sel[0]) ? 1'b0 : ((sel[1]) ? 1'b1 : a);
    b_t = (sel[2]) ? 1'b0 : ((sel[3]) ? 1'b1 : b);
    c_t = (sel[4]) ? 1'b0 : ((sel[5]) ? 1'b1 : c);
    d_t = (sel[6]) ? 1'b0 : ((sel[7]) ? 1'b1 : d);
    y = (sel[8]) ? 1'b0 : ((sel[9]) ? 1'b1 : y_t);
end
endmodule
