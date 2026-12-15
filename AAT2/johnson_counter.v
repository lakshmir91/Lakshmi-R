module johnson_counter (
    input wire clk,
    input wire reset,
    output reg [3:0] q
);

always @(posedge clk) begin
    if (reset) begin
        q <= 4'b0000;
    end
    else begin
        q <= {~q[0], q[3:1]};
    end
end

endmodule

`timescale 1ns/1ps

module johnson_counter_tb;

reg clk;
reg reset;

wire [3:0] q;

// Instantiate the Johnson Counter
johnson_counter uut (
    .clk(clk),
    .reset(reset),
    .q(q)
);

// Clock Generation (10ns period)
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test Sequence
initial begin

    $dumpfile("j_counter.vcd");
    $dumpvars(0, johnson_counter_tb);

    // Initialize
    reset = 1;
    #10;

    reset = 0;
    #10;

    // Apply reset again mid-run
    reset = 1;
    #10;

    reset = 0;
    #50;

    $finish;

end

endmodule
