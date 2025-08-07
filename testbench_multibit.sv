`timescale 1ns / 1ps

module testbench_multibit;

    reg clk = 0;
    reg reset = 1;
    reg enable = 0;
    reg [15:0] data_in;
    reg [15:0] fault_mask;
    reg [15:0] fault_value;
    wire [15:0] crc_out;

    integer csv;

    // DUT
    crc16_fault_multibit uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .data_in(data_in),
        .fault_mask(fault_mask),
        .fault_value(fault_value),
        .crc_out(crc_out)
    );

    // Clock
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench_multibit);

        csv = $fopen("crc_fault_multibit.csv", "w");
        $fwrite(csv, "Time_ns,Data_in,FaultMask,FaultValue,CRC_out\n");

        #10 reset = 0;

        apply_vector(16'hA5A5, 16'h0000, 16'h0000); // No fault
        apply_vector(16'h1234, 16'h000F, 16'h000A); // Lower 4 bits masked
        apply_vector(16'h0F0F, 16'h00FF, 16'h0055); // Middle byte faults
        apply_vector(16'hFFFF, 16'hFFFF, 16'hAAAA); // All bits with alternating stuck-at
        apply_vector(16'h8000, 16'h8000, 16'h0000); // Stuck-at-0 at MSB
        apply_vector(16'h0001, 16'h8000, 16'h8000); // Stuck-at-1 at MSB

        #50 $fclose(csv);
        #10 $finish;
    end

    task apply_vector(input [15:0] data, input [15:0] mask, input [15:0] value);
        begin
            @(negedge clk);
            data_in = data;
            fault_mask = mask;
            fault_value = value;
            enable = 1;
            @(negedge clk);
            enable = 0;
        end
    endtask

    always @(posedge clk) begin
        if (enable) begin
            $fwrite(csv, "%0t,%h,%h,%h,%h\n", $time, data_in, fault_mask, fault_value, crc_out);
        end
    end

endmodule
