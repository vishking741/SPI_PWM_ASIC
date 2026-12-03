`timescale 1ns/1ps

// =============================================================================
// Module : spi_pwm4_ss_8u
// Target : SCL 0.8 um CMOS (scl_cp8d), 5V, frame2mmx2mm (12 user I/O pads)
// Desc   : 4-Channel 8-Bit PWM Controller with SPI Mode 0 Slave & 2-Bit Select
// =============================================================================
module spi_pwm4_ss (
    input  wire       clk,       // System clock (2 MHz on Arduino, 10 MHz STA)
    input  wire       rst_n,     // Active-low asynchronous reset (maps to DFCL11)

    // SPI Mode 0 Slave Interface (CPOL=0, CPHA=0, 8-bit frame, MSB first)
    input  wire       spi_sclk,
    input  wire       spi_mosi,
    input  wire       spi_cs_n,
    output reg        spi_miso,

    // 2-Bit Hardware Channel Select (00=LED0, 01=LED1, 10=LED2, 11=LED3)
    input  wire [1:0] ss,

    // 4-Channel 8-Bit Glitch-Free PWM Outputs (0=0V, 128=2.5V, 255=5V)
    output reg  [3:0] pwm_out
);

    // -------------------------------------------------------------------------
    // 1. Input Synchronizers & Edge Detectors (clk domain)
    // -------------------------------------------------------------------------
    reg [2:0] sclk_ff;
    reg [2:0] cs_ff;
    reg [1:0] mosi_ff;
    reg [1:0] ss0_ff;
    reg [1:0] ss1_ff;

    always @(posedge clk) begin
        if (!rst_n) begin
            sclk_ff <= 3'b000;
            cs_ff   <= 3'b111;
            mosi_ff <= 2'b00;
            ss0_ff  <= 2'b00;
            ss1_ff  <= 2'b00;
        end else begin
            sclk_ff <= {sclk_ff[1:0], spi_sclk};
            cs_ff   <= {cs_ff[1:0],   spi_cs_n};
            mosi_ff <= {mosi_ff[0],   spi_mosi};
            ss0_ff  <= {ss0_ff[0],    ss[0]};
            ss1_ff  <= {ss1_ff[0],    ss[1]};
        end
    end

    wire       sclk_rise = (sclk_ff[2:1] == 2'b01);
    wire       sclk_fall = (sclk_ff[2:1] == 2'b10);
    wire       cs_active = ~cs_ff[1];
    wire       cs_fall   = (cs_ff[2:1] == 2'b10);
    wire       cs_rise   = (cs_ff[2:1] == 2'b01);
    wire       mosi_sync = mosi_ff[1];
    wire [1:0] ss_sync   = {ss1_ff[1], ss0_ff[1]};

    // -------------------------------------------------------------------------
    // 2. Duty Cycle Registers & Live Readback Mux
    // -------------------------------------------------------------------------
    reg [7:0] duty0;
    reg [7:0] duty1;
    reg [7:0] duty2;
    reg [7:0] duty3;

    reg [7:0] sel_duty_live;
    always @(*) begin
        case (ss_sync)
            2'd0: sel_duty_live = duty0;
            2'd1: sel_duty_live = duty1;
            2'd2: sel_duty_live = duty2;
            2'd3: sel_duty_live = duty3;
            default: sel_duty_live = 8'd0;
        endcase
    end

    // -------------------------------------------------------------------------
    // 3. SPI Mode 0 Shift Engine, Channel Lock & 8-Bit Frame Guard
    // -------------------------------------------------------------------------
    reg [7:0] rx_shift;
    reg [7:0] tx_shift;
    reg [3:0] bit_cnt;
    reg [1:0] ss_latched;

    always @(posedge clk) begin
        if (!rst_n) begin
            rx_shift   <= 8'd0;
            tx_shift   <= 8'd0;
            bit_cnt    <= 4'd0;
            ss_latched <= 2'd0;
            spi_miso   <= 1'b0;
            duty0      <= 8'd0;
            duty1      <= 8'd0;
            duty2      <= 8'd0;
            duty3      <= 8'd0;
        end else begin
            if (cs_fall) begin
                // Lock target channel, clear rx_shift, and preload MISO MSB
                ss_latched <= ss_sync;
                rx_shift   <= 8'd0;
                bit_cnt    <= 4'd0;
                tx_shift   <= sel_duty_live;
                spi_miso   <= sel_duty_live[7];
            end else if (cs_rise) begin
                // Commit write only if exactly 8 bits were received
                if (bit_cnt == 4'd8) begin
                    case (ss_latched)
                        2'd0: duty0 <= rx_shift;
                        2'd1: duty1 <= rx_shift;
                        2'd2: duty2 <= rx_shift;
                        2'd3: duty3 <= rx_shift;
                        default: ;
                    endcase
                end
                bit_cnt  <= 4'd0;
                spi_miso <= 1'b0;
            end else if (cs_active) begin
                // Sample MOSI on SCLK rising edge
                if (sclk_rise) begin
                    rx_shift <= {rx_shift[6:0], mosi_sync};
                    if (bit_cnt != 4'd15) begin
                        bit_cnt <= bit_cnt + 4'd1;
                    end
                end

                // Shift next MISO bit on SCLK falling edge
                if (sclk_fall) begin
                    tx_shift <= {tx_shift[6:0], 1'b0};
                    spi_miso <= tx_shift[6];
                end
            end
        end
    end

    // -------------------------------------------------------------------------
    // 4. 8-Bit Free-Running PWM Counter & Glitch-Free Comparators
    // -------------------------------------------------------------------------
    reg [7:0] pwm_cnt;

    always @(posedge clk) begin
        if (!rst_n)
            pwm_cnt <= 8'd0;
        else
            pwm_cnt <= pwm_cnt + 8'd1;
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            pwm_out <= 4'b0000;
        end else begin
            pwm_out[0] <= (duty0 == 8'd0) ? 1'b0 : (duty0 == 8'hFF) ? 1'b1 : (pwm_cnt < duty0);
            pwm_out[1] <= (duty1 == 8'd0) ? 1'b0 : (duty1 == 8'hFF) ? 1'b1 : (pwm_cnt < duty1);
            pwm_out[2] <= (duty2 == 8'd0) ? 1'b0 : (duty2 == 8'hFF) ? 1'b1 : (pwm_cnt < duty2);
            pwm_out[3] <= (duty3 == 8'd0) ? 1'b0 : (duty3 == 8'hFF) ? 1'b1 : (pwm_cnt < duty3);
        end
    end

endmodule
