////////////////////////////////////////////////////////////////////////////////
// Test bench pentru procesorul miniPIC24
// Secventa: IORL
// INW0 = 16'h8000   INW1 = 16'h0000
// Perioada de ceas 20 ns (10 ns High / 10 ns Low), offset 100 ns.
////////////////////////////////////////////////////////////////////////////////
`timescale 1ns/1ps

module tb_iorl;
    reg Clk = 1'b0;
    reg [15:0] INW0 = 16'b0000000000000000;
    reg [15:0] INW1 = 16'b0000000000000000;
    wire [15:0] OUTW0;

    parameter PERIOD = 20;
    parameter real DUTY_CYCLE = 0.5;
    parameter OFFSET = 100;

    initial    // Clock process for Clk
    begin
        #OFFSET;
        forever
        begin
            Clk = 1'b0;
            #(PERIOD-(PERIOD*DUTY_CYCLE)) Clk = 1'b1;
            #(PERIOD*DUTY_CYCLE);
        end
    end

    PIC24 UUT (
        .Clk(Clk),
        .INW0(INW0),
        .INW1(INW1),
        .OUTW0(OUTW0));

    initial begin
        // -------------  Current Time:  105ns
        #105;
        INW0 = 16'b1000000000000000;
        INW1 = 16'b0000000000000000;
        // -------------------------------------
    end

endmodule
