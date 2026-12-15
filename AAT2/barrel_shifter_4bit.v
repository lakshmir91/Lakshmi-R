module barrel_shifter_4bit (
    input [3:0] data_in,
    input [1:0] shift_amt,
    input direction,
    output [3:0] data_out
);

reg [3:0] shifted;

always @(*) begin
    case (direction)

        1'b0: begin
            // Left Shift
            case (shift_amt)
                2'b00: shifted = data_in;
                2'b01: shifted = {data_in[2:0], 1'b0};
                2'b10: shifted = {data_in[1:0], 2'b00};
                2'b11: shifted = {data_in[0], 3'b000};
                default: shifted = data_in;
            endcase
        end

        1'b1: begin
            // Right Shift
            case (shift_amt)
                2'b00: shifted = data_in;
                2'b01: shifted = {1'b0, data_in[3:1]};
                2'b10: shifted = {2'b00, data_in[3:2]};
                2'b11: shifted = {3'b000, data_in[3]};
                default: shifted = data_in;
            endcase
        end

        default: shifted = data_in;

    endcase
end

assign data_out = shifted;

endmodule


`timescale 1ns/1ps

module tb_barrel_shifter_4bit;

reg [3:0] data_in;
reg [1:0] shift_amt;
reg direction;

wire [3:0] data_out;

// Instantiate the Design Under Test
barrel_shifter_4bit uut (
    .data_in(data_in),
    .shift_amt(shift_amt),
    .direction(direction),
    .data_out(data_out)
);

initial begin

    $monitor("Time=%0t | Direction=%b | Data_in=%b | Shift_amt=%b | Data_out=%b",
             $time, direction, data_in, shift_amt, data_out);

    // Left Shift
    direction = 0;
    data_in = 4'b1011;

    shift_amt = 2'b00; #5;
    shift_amt = 2'b01; #5;
    shift_amt = 2'b10; #5;
    shift_amt = 2'b11; #5;

    // Right Shift
    direction = 1;

    shift_amt = 2'b00; #5;
    shift_amt = 2'b01; #5;
    shift_amt = 2'b10; #5;
    shift_amt = 2'b11; #5;

    $finish;

end

endmodule
