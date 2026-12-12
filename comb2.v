
module comb2 (
    input a, b,
    input [2:0] sel,
    output reg y
);

reg a_t, b_t;
wire y_t;
assign y_t = a_t & b_t;

always @(*) begin
    case (sel)
        3'b000: begin
            a_t = a;
            b_t = b;
            y = y_t;
        end
        3'b001: begin
            a_t = 1'b0;
            b_t = b;
            y = y_t;
        end
        3'b010: begin
            a_t = 1'b1;
            b_t = b;
            y = y_t;
        end
        3'b011: begin
            a_t = a;
            b_t = 1'b0;
            y = y_t;
        end
        3'b100: begin
            a_t = a;
            b_t = 1'b1;
            y = y_t;
        end
        3'b101: begin
            a_t = a;
            b_t = b;
            y = 1'b0;
        end
        3'b110: begin
            a_t = a;
            b_t = b;
            y = 1'b1;
        end        
    endcase
end

endmodule