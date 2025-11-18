//and_gate_tb


`timescale 1ns/1ps

module and_tb;

    reg a, b;
    wire c;

    // Instantiating the AND gate
    and_gate uut (
        .a(a),
        .b(b),
        .c(c)
    );

   initial begin
    $dumpfile("andGate.vcd");   // Name of VCD file
    $dumpvars(0, uut);          // Dump all signals inside module uut

    a = 0; b = 0; #50;
    a = 0; b = 1; #50;
    a = 1; b = 0; #50;
    a = 1; b = 1; #50;

    $finish;
end


    initial begin
        $monitor("TIME=%0t | a=%b, b=%b | c=%b", $time, a, b, c);
    end

endmodule
