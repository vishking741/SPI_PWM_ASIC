`timescale 1ns/1ps

module tb_spi_pwm4_ss;

    reg        clk;
    reg        rst_n;
    reg        spi_sclk;
    reg        spi_mosi;
    reg        spi_cs_n;
    wire       spi_miso;
    reg  [1:0] ss;
    wire [3:0] pwm_out;

    reg  [7:0] model [0:3];
    reg  [7:0] vals  [0:7];
    integer    high_cnt [0:3];
    integer    errors;
    integer    tests;
    integer    i;
    reg  [7:0] v;
    reg  [7:0] rd;
    reg [15:0] rx;

    spi_pwm4_ss uut (
        .clk      (clk),
        .rst_n    (rst_n),
        .spi_sclk (spi_sclk),
        .spi_mosi (spi_mosi),
        .spi_cs_n (spi_cs_n),
        .spi_miso (spi_miso),
        .ss       (ss),
        .pwm_out  (pwm_out)
    );

    initial clk = 1'b0;
    always #250 clk = ~clk;


    initial begin
            
        // SDF Annotation                   --files not required for RTL simulation
        // This tells iverilog to apply timing delays to the 'uut' instance
           $sdf_annotate("/home/echiphub/OpenLaneUser/designs/project_scl_cp8d/spi_pwm4_ss/runs/RUN/results/sta/spi_pwm4_ss_rt.sdf", uut);
       end   

    initial begin
        #200000000;
        $display("[FAIL] watchdog timeout");
        $finish;
    end

    task check;
        input [8*12-1:0] name;
        input integer    got;
        input integer    expected;
        begin
            tests = tests + 1;
            if (got !== expected) begin
                $display("[FAIL] %0s: got %0d expected %0d", name, got, expected);
                errors = errors + 1;
            end else begin
                $display("[PASS] %0s: %0d", name, got);
            end
        end
    endtask

    task spi_xfer;
        input  [1:0]  channel;
        input  [15:0] tx_data;
        input  integer num_bits;
        input  integer ss_chg_at;
        input  [1:0]  ss_new;
        output [15:0] rx_data;
        integer b;
        begin
            rx_data  = 16'd0;
            ss       = channel;
            spi_sclk = 1'b0;
            #2000;
            spi_cs_n = 1'b0;
            #4000;
            for (b = num_bits - 1; b >= 0; b = b - 1) begin
                if (b == ss_chg_at) ss = ss_new;
                spi_mosi = tx_data[b];
                #4000;
                spi_sclk = 1'b1;
                rx_data[b] = spi_miso;
                #4000;
                spi_sclk = 1'b0;
            end
            #4000;
            spi_cs_n = 1'b1;
            spi_mosi = 1'b0;
            #4000;
        end
    endtask

    task xfer8;
        input  [1:0] channel;
        input  [7:0] data;
        output [7:0] rdata;
        reg   [15:0] r;
        begin
            spi_xfer(channel, {8'd0, data}, 8, -1, 2'd0, r);
            rdata = r[7:0];
        end
    endtask

    task write_check;
        input [1:0] channel;
        input [7:0] data;
        reg   [7:0] old;
        begin
            xfer8(channel, data, old);
            check("old value", old, model[channel]);
            model[channel] = data;
        end
    endtask

    task read_check;
        input [1:0] channel;
        reg   [7:0] old;
        begin
            xfer8(channel, model[channel], old);
            check("readback", old, model[channel]);
        end
    endtask

    task read_all;
        integer c;
        begin
            for (c = 0; c < 4; c = c + 1) read_check(c[1:0]);
        end
    endtask

    task guard_xfer;
        input [1:0]  channel;
        input [15:0] data;
        input integer nbits;
        reg  [15:0]  r;
        begin
            spi_xfer(channel, data, nbits, -1, 2'd0, r);
            read_check(channel);
        end
    endtask

    task measure;
        integer c;
        integer n;
        begin
            for (c = 0; c < 4; c = c + 1) high_cnt[c] = 0;
            for (n = 0; n < 256; n = n + 1) begin
                @(posedge clk);
                for (c = 0; c < 4; c = c + 1)
                    if (pwm_out[c]) high_cnt[c] = high_cnt[c] + 1;
            end
        end
    endtask

    task check_pwm_model;
        integer c;
        integer w;
        integer e;
        begin
            for (w = 0; w < 2; w = w + 1) begin
                measure;
                for (c = 0; c < 4; c = c + 1) begin
                    e = (model[c] == 8'hFF) ? 256 : model[c];
                    check("pwm high", high_cnt[c], e);
                end
            end
        end
    endtask

    initial begin
        $dumpfile("tb_spi_pwm4_ss.vcd");
        $dumpvars(0, tb_spi_pwm4_ss);

        errors   = 0;
        tests    = 0;
        rst_n    = 1'b0;
        spi_sclk = 1'b0;
        spi_mosi = 1'b0;
        spi_cs_n = 1'b1;
        ss       = 2'd0;
        for (i = 0; i < 4; i = i + 1) model[i] = 8'd0;

        vals[0] = 8'd0;
        vals[1] = 8'd1;
        vals[2] = 8'd2;
        vals[3] = 8'd127;
        vals[4] = 8'd128;
        vals[5] = 8'd129;
        vals[6] = 8'd254;
        vals[7] = 8'd255;

        #2000;
        check("rst pwm", pwm_out, 0);
        rst_n = 1'b1;
        #2000;

        read_all;
        check_pwm_model;

        write_check(2'd0, 8'h3C);
        write_check(2'd1, 8'd64);
        write_check(2'd2, 8'd128);
        write_check(2'd3, 8'd255);
        read_all;
        check_pwm_model;

        write_check(2'd0, 8'd1);
        write_check(2'd1, 8'd254);
        write_check(2'd2, 8'd0);
        write_check(2'd3, 8'd127);
        read_all;
        check_pwm_model;

        guard_xfer(2'd2, 16'h00FF, 0);
        guard_xfer(2'd2, 16'h00FF, 1);
        guard_xfer(2'd2, 16'h000F, 4);
        guard_xfer(2'd2, 16'h00FF, 7);
        guard_xfer(2'd2, 16'h01FF, 9);
        guard_xfer(2'd2, 16'h0FFF, 12);
        guard_xfer(2'd2, 16'hFFFF, 16);
        guard_xfer(2'd2, 16'h0000, 15);
        read_all;
        check_pwm_model;

        spi_xfer(2'd1, 16'h00A5, 8, 3, 2'd3, rx);
        check("lock miso", rx[7:0], model[1]);
        model[1] = 8'hA5;
        read_all;
        check_pwm_model;

        spi_xfer(2'd3, 16'h005A, 8, 7, 2'd0, rx);
        check("lock miso", rx[7:0], model[3]);
        model[3] = 8'h5A;
        read_all;

        for (i = 0; i < 8; i = i + 1) begin
            v = vals[i];
            write_check(2'd0, v);
            write_check(2'd1, 8'hFF - v);
            write_check(2'd2, v ^ 8'h55);
            write_check(2'd3, vals[7 - i]);
            read_all;
            check_pwm_model;
        end

        #1234;
        rst_n = 1'b0;
        @(posedge clk) #100;
        check("rst pwm", pwm_out, 0);
        #900;
        rst_n = 1'b1;
        #2000;
        for (i = 0; i < 4; i = i + 1) model[i] = 8'd0;
        read_all;
        check_pwm_model;

        $display("%0d checks, %0d error(s)", tests, errors);
        if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("SIMULATION FAILED with %0d error(s).", errors);

        $finish;
    end

endmodule
