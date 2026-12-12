
module tb_comb3;
reg a, b, c;
reg [3:0] sel;
wire y;
comb3 DUT (a, b, c, sel, y);
integer i;

reg [7:0] y_true;
task test(); begin
    for (i=0; i<8; i=i+1) begin 
        {a,b,c} = i; #10; 
        $write("a=%0b, b=%0b, c=%0b, y=%0b", a, b, c, y);
        if (y != y_true[i]) $display("\t#test vector"); else $display();
    end
end
endtask

initial begin
    $display("IDEAL CONDITION");
    sel = 4'd0;
    for (i=0; i<8; i=i+1) begin 
        {a,b,c} = i; #10; 
        y_true[i] = y;
        $display("a=%0b, b=%0b, c=%0b, y=%0b", a, b, c, y); 
    end
    $display("A STUCK AT 0");
    sel = 4'd1;
    test();
    $display("A STUCK AT 1");
    sel = 4'd2;
    test();
    $display("B STUCK AT 0");
    sel = 4'd3;
    test();
    $display("B STUCK AT 1");
    sel = 4'd4;
    test();  
    $display("C STUCK AT 0");
    sel = 4'd5;
    test();
    $display("C STUCK AT 1");
    sel = 4'd6;
    test();
    $display("Y STUCK AT 0");
    sel = 4'd9;
    test();
    $display("Y STUCK AT 1");
    sel = 4'd10;
    test();
    $finish;
end
endmodule
