
module tb_comb2;
reg a, b;
reg [5:0] sel;
wire y;
comb2 DUT (a, b, sel, y);
integer i;
reg [3:0] y_true;
task test(); begin
    for (i=0; i<4; i=i+1) begin 
        {a,b} = i; #10; 
        $write("a=%0b, b=%0b, y=%0b", a, b, y);
        if (y != y_true[i]) $display("\t#test vector"); else $display();
    end
end
endtask

initial begin
    $display("IDEAL CONDITION");
    sel = 6'd0;
    for (i=0; i<4; i=i+1) begin 
        {a,b} = i; #10; 
        y_true[i] = y;
        $display("a=%0b, b=%0b, y=%0b", a, b, y); 
    end
    $display("A STUCK AT 0");
    sel = 6'd1;
    test();
    $display("A STUCK AT 1");
    sel = 6'd2;
    test();
    $display("B STUCK AT 0");
    sel = 6'd4;
    test();
    $display("B STUCK AT 1");
    sel = 6'd8;
    test();  
    $display("Y STUCK AT 0");
    sel = 6'd16;
    test();
    $display("Y STUCK AT 1");
    sel = 6'd32;
    test();
    $finish;
end
endmodule
