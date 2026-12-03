#include <SPI.h>

// =========================================================================
// Finalized Arduino Uno Pinout for spi_pwm4_ss (16-Pin DIP COB)
// =========================================================================
const uint8_t PIN_CLK      = 9;   // Timer1 OC1A -> DIP Pin 7  (PAD1: clk)
const uint8_t PIN_RST_N    = 4;   // Sync reset  -> DIP Pin 8  (PAD2: rst_n)
const uint8_t PIN_SPI_CS_N = 10;  // SPI CS      -> DIP Pin 9  (PAD3: spi_cs_n)
const uint8_t PIN_SS0      = 5;   // Select LSB  -> DIP Pin 15 (PAD7: ss[0])
const uint8_t PIN_SS1      = 6;   // Select MSB  -> DIP Pin 16 (PAD8: ss[1])
// Hardware SPI pins on Arduino Uno:
//   D13 (SCK)  -> DIP Pin 10 (PAD4: spi_sclk)
//   D11 (MOSI) -> DIP Pin 11 (PAD5: spi_mosi)
//   D12 (MISO) <- DIP Pin 14 (PAD6: spi_miso)

// Timer1 OC1A = 16 MHz / (2 * (CLK_OCR1A + 1))
//   CLK_OCR1A = 3 -> 2.0 MHz (matches Verilog comment; PWM = 7.81 kHz)
//   CLK_OCR1A = 7 -> 1.0 MHz (PWM = 3.91 kHz)
//   Comment out startHardwareClock2MHz() if using an external 10 MHz 5V oscillator
const uint8_t CLK_OCR1A = 3;

// SPI Mode 0 (CPOL=0, CPHA=0), MSB first, 125 kHz (16x slower than 2 MHz clk)
SPISettings asicSpi(125000, MSBFIRST, SPI_MODE0);

bool autoSweepEnabled = true;

void startHardwareClock2MHz() {
  pinMode(PIN_CLK, OUTPUT);
  TCCR1A = 0;
  TCCR1B = 0;
  TCNT1  = 0;
  OCR1A  = CLK_OCR1A;
  TCCR1A = _BV(COM1A0);               // Toggle D9 (OC1A) on compare match
  TCCR1B = _BV(WGM12) | _BV(CS10);    // CTC mode, prescaler = 1
}

void resetAsic() {
  digitalWrite(PIN_SPI_CS_N, HIGH);
  digitalWrite(PIN_RST_N, LOW);
  delay(10);                          // Clock must already be running (sync reset)
  digitalWrite(PIN_RST_N, HIGH);
  delay(5);
}

// Writes 1 exact byte (8 bits) to channel 0..3 using ss[1:0] hardware select.
// Returns the PREVIOUS 8-bit duty cycle stored in that channel via MISO.
uint8_t spiWriteChannel(uint8_t channel, uint8_t duty) {
  // 1. Set hardware channel select ss[1:0] before CS falls
  digitalWrite(PIN_SS0, (channel & 0x01) ? HIGH : LOW);
  digitalWrite(PIN_SS1, (channel & 0x02) ? HIGH : LOW);
  delayMicroseconds(5);               // Let 2-FF ss_sync settle (>= 10 clk cycles)

  // 2. Assert CS LOW and allow cs_fall to latch ss_latched & preload MISO MSB
  SPI.beginTransaction(asicSpi);
  digitalWrite(PIN_SPI_CS_N, LOW);
  delayMicroseconds(5);

  // 3. Transfer EXACTLY 8 bits (required by bit_cnt == 4'd8 guard)
  uint8_t prevDuty = SPI.transfer(duty);

  // 4. Wait for 8th sclk_rise to settle, then deassert CS to commit dutyX
  delayMicroseconds(5);
  digitalWrite(PIN_SPI_CS_N, HIGH);
  SPI.endTransaction();
  delayMicroseconds(5);

  return prevDuty;
}

// Proves SPI + internal registers work by checking live MISO readback
void runRegisterSelfTest() {
  const uint8_t testVals[4] = {0x11, 0x44, 0x88, 0xCC};
  bool allPass = true;

  Serial.println(F("Running 4-channel SPI MISO readback self-test..."));

  // Pass 1: Write test patterns (previous values right after reset must be 0x00)
  for (uint8_t ch = 0; ch < 4; ch++) {
    uint8_t prev = spiWriteChannel(ch, testVals[ch]);
    if (prev != 0x00) allPass = false;
  }

  // Pass 2: Overwrite with 0x00 and verify MISO returns testVals[ch]
  for (uint8_t ch = 0; ch < 4; ch++) {
    uint8_t readback = spiWriteChannel(ch, 0x00);
    Serial.print(F("  CH"));
    Serial.print(ch);
    Serial.print(F(": wrote 0x"));
    Serial.print(testVals[ch], HEX);
    Serial.print(F(" | readback 0x"));
    Serial.print(readback, HEX);
    if (readback == testVals[ch]) {
      Serial.println(F(" [PASS]"));
    } else {
      Serial.println(F(" [FAIL]"));
      allPass = false;
    }
  }

  Serial.println(allPass ? F("Self-test PASSED.") : F("Self-test FAILED — check wiring/clock."));
}

void handleSerialCommand() {
  if (!Serial.available()) return;

  String line = Serial.readStringUntil('\n');
  line.trim();
  if (line.length() == 0) return;

  if (line.equalsIgnoreCase("sweep")) {
    autoSweepEnabled = true;
    Serial.println(F("Auto-sweep ON."));
    return;
  }
  if (line.equalsIgnoreCase("test")) {
    autoSweepEnabled = false;
    resetAsic();
    runRegisterSelfTest();
    return;
  }

  int ch = 0, duty = 0;
  if (sscanf(line.c_str(), "%d %d", &ch, &duty) == 2 && ch >= 0 && ch <= 3 && duty >= 0 && duty <= 255) {
    autoSweepEnabled = false;
    uint8_t prev = spiWriteChannel((uint8_t)ch, (uint8_t)duty);
    Serial.print(F("CH"));
    Serial.print(ch);
    Serial.print(F(" -> New Duty="));
    Serial.print(duty);
    Serial.print(F(" | Prev MISO="));
    Serial.println(prev);
  } else {
    Serial.println(F("Commands: '<ch 0-3> <duty 0-255>', 'test', or 'sweep'"));
  }
}

void setup() {
  Serial.begin(115200);

  pinMode(PIN_RST_N, OUTPUT);
  pinMode(PIN_SPI_CS_N, OUTPUT);
  pinMode(PIN_SS0, OUTPUT);
  pinMode(PIN_SS1, OUTPUT);

  digitalWrite(PIN_SPI_CS_N, HIGH);
  digitalWrite(PIN_SS0, LOW);
  digitalWrite(PIN_SS1, LOW);

  // 1. Start 2 MHz clock FIRST (required because rst_n is synchronous)
  startHardwareClock2MHz();

  // 2. Initialize SPI Mode 0 hardware
  SPI.begin();

  // 3. Apply synchronous reset pulse
  resetAsic();

  Serial.println(F("================================================"));
  Serial.println(F("SCL 0.8um spi_pwm4_ss ASIC Bring-Up (2 MHz clk)"));
  Serial.println(F("Commands: '<ch 0-3> <duty 0-255>', 'test', 'sweep'"));
  Serial.println(F("================================================"));

  // 4. Verify all 4 duty registers via MISO before starting LED sweep
  runRegisterSelfTest();
}

void loop() {
  handleSerialCommand();

  if (autoSweepEnabled) {
    static uint8_t phase = 0;
    for (uint8_t ch = 0; ch < 4; ch++) {
      uint8_t duty = (uint8_t)(phase + ch * 64);
      spiWriteChannel(ch, duty);
    }
    phase += 4;
    delay(40);
  }
}