`timescale 1ns/1ps

module tb_mux_4to1;

    reg I0;
    reg I1;
    reg I2;
    reg I3;

    reg S1;
    reg S0;

    wire Y;

    // Instantiate 4:1 MUX
    mux_4to1 uut (
        .I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(I3),
        .S1(S1),
        .S0(S0),
        .Y(Y)
    );

    // Generate waveform
    initial begin
        $dumpfile("mux.vcd");
        $dumpvars(0, tb_mux_4to1);
    end

    // Monitor output
    initial begin
        $monitor(
            "Time=%0t | I0=%b I1=%b I2=%b I3=%b | S1=%b S0=%b | Y=%b",
            $time,
            I0, I1, I2, I3,
            S1, S0,
            Y
        );
    end

    initial begin

        // Input values
        I0 = 1'b1;
        I1 = 1'b0;
        I2 = 1'b1;
        I3 = 1'b0;

        // -----------------------------
        // TEST 1: Select I0
        // -----------------------------

        S1 = 1'b0;
        S0 = 1'b0;

        #10;

        // -----------------------------
        // TEST 2: Select I1
        // -----------------------------

        S1 = 1'b0;
        S0 = 1'b1;

        #10;

        // -----------------------------
        // TEST 3: Select I2
        // -----------------------------

        S1 = 1'b1;
        S0 = 1'b0;

        #10;

        // -----------------------------
        // TEST 4: Select I3
        // -----------------------------

        S1 = 1'b1;
        S0 = 1'b1;

        #10;

        $finish;

    end

endmodule