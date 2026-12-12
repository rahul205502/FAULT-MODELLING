
module comb3 (
    input a, b, c,
    input [3:0] sel,
    output reg y
);
reg a_t, b_t, c_t;
wire y_t = a_t&b_t | c_t;

always @(*) begin
    case (sel)
        4'h0: begin
            a_t = a;
            b_t = b;
            c_t = c;
            y = y_t;
        end
        4'h1: begin
            a_t = 1'b0;
            b_t = b;
            c_t = c;
            y = y_t;
        end
        4'h2: begin
            a_t = 1'b1;
            b_t = b;
            c_t = c;
            y = y_t;
        end            
        4'h3: begin
            a_t = a;
            b_t = 1'b0;
            c_t = c;
            y = y_t;
        end            
        4'h4: begin
            a_t = a;
            b_t = 1'b1;
            c_t = c;
            y = y_t;
        end        
        4'h5: begin
            a_t = a;
            b_t = b;
            c_t = 1'b0;
            y = y_t;
        end        
        4'h6: begin
            a_t = a;
            b_t = b;
            c_t = 1'b1;
            y = y_t;
        end        
        4'h7: begin
            a_t = a;
            b_t = b;
            c_t = c;
            y = 1'b0;
        end 
        4'h8: begin
            a_t = a;
            b_t = b;
            c_t = c;
            y = 1'b1;
        end          
    endcase
end

endmodule     