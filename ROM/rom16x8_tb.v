```verilog
`timescale 1ns/1ps

module rom16x8_tb;

    reg [3:0] address;
    wire [7:0] data;

    // Instantiate ROM
    rom16x8 uut (
        .address(address),
        .data(data)
    );

    initial begin

        // Generate waveform
        $dumpfile("waveform.vcd");
        $dumpvars(0, rom16x8_tb);

        $display("========================================");
        $display("       16 x 8 ROM Simulation");
        $display("========================================");
        $display("Address\tData");
        $display("----------------");

        // Test all 16 addresses
        address = 4'h0; #10;
        $display("  %h\t %h", address, data);

        address = 4'h1; #10;
        $display("  %h\t %h", address, data);

        address = 4'h2; #10;
        $display("  %h\t %h", address, data);

        address = 4'h3; #10;
        $display("  %h\t %h", address, data);

        address = 4'h4; #10;
        $display("  %h\t %h", address, data);

        address = 4'h5; #10;
        $display("  %h\t %h", address, data);

        address = 4'h6; #10;
        $display("  %h\t %h", address, data);

        address = 4'h7; #10;
        $display("  %h\t %h", address, data);

        address = 4'h8; #10;
        $display("  %h\t %h", address, data);

        address = 4'h9; #10;
        $display("  %h\t %h", address, data);

        address = 4'hA; #10;
        $display("  %h\t %h", address, data);

        address = 4'hB; #10;
        $display("  %h\t %h", address, data);

        address = 4'hC; #10;
        $display("  %h\t %h", address, data);

        address = 4'hD; #10;
        $display("  %h\t %h", address, data);

        address = 4'hE; #10;
        $display("  %h\t %h", address, data);

        address = 4'hF; #10;
        $display("  %h\t %h", address, data);

        $display("----------------------------------------");
        $display("Simulation completed successfully.");
        $display("----------------------------------------");

        $finish;
    end

endmodule
```
