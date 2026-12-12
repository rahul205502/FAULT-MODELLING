
module comb4 (
    input  a, b, c, d,
    input [3:0] sel,
    output reg y
); 
reg a_t, b_t, c_t, d_t;
wire y_t = (a_t&b_t) | (c_t&d_t);

always @(*) begin
    case (sel)
        4'd0: begin
            {a_t, b_t, c_t, d_t} = {a, b, c, d};
            y = y_t;
        end
        4'd1: begin
            {a_t, b_t, c_t, d_t} = {1'b0, b, c, d};
            y = y_t;
        end
        4'd2: begin
            {a_t, b_t, c_t, d_t} = {1'b1, b, c, d};
            y = y_t;
        end         
        4'd3: begin
            {a_t, b_t, c_t, d_t} = {a, 1'b0, c, d};
            y = y_t;
        end                 
        4'd4: begin
            {a_t, b_t, c_t, d_t} = {a, 1'b1, c, d};
            y = y_t;
        end        
        4'd5: begin
            {a_t, b_t, c_t, d_t} = {a, b, 1'b0, d};
            y = y_t;
        end        
        4'd6: begin
            {a_t, b_t, c_t, d_t} = {a, b, 1'b1, d};
            y = y_t;
        end        
        4'd7: begin
            {a_t, b_t, c_t, d_t} = {a, b, c, 1'b0};
            y = y_t;
        end        
        4'd8: begin
            {a_t, b_t, c_t, d_t} = {a, b, c, 1'b1};
            y = y_t;
        end        
        4'd9: begin
            {a_t, b_t, c_t, d_t} = {a, b, c, d};
            y = 1'b0;
        end        
        4'd10: begin
            {a_t, b_t, c_t, d_t} = {a, b, c, d};
            y = 1'b1;
        end        
    endcase
end
endmodule