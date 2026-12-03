module spi_pwm4_ss (clk,
    rst_n,
    spi_cs_n,
    spi_miso,
    spi_mosi,
    spi_sclk,
    pwm_out,
    ss);
 input clk;
 input rst_n;
 input spi_cs_n;
 output spi_miso;
 input spi_mosi;
 input spi_sclk;
 output [3:0] pwm_out;
 input [1:0] ss;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _176_;
 wire _177_;
 wire _178_;
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire _185_;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _191_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire _196_;
 wire _197_;
 wire _198_;
 wire _199_;
 wire _200_;
 wire _201_;
 wire _202_;
 wire _203_;
 wire _204_;
 wire _205_;
 wire _206_;
 wire _207_;
 wire _208_;
 wire _209_;
 wire _210_;
 wire _211_;
 wire _212_;
 wire _213_;
 wire _214_;
 wire _215_;
 wire _216_;
 wire _217_;
 wire _218_;
 wire _219_;
 wire _220_;
 wire _221_;
 wire _222_;
 wire _223_;
 wire _224_;
 wire _225_;
 wire _226_;
 wire _227_;
 wire _228_;
 wire _229_;
 wire _230_;
 wire _231_;
 wire _232_;
 wire _233_;
 wire _234_;
 wire _235_;
 wire _236_;
 wire _237_;
 wire _238_;
 wire _239_;
 wire _240_;
 wire _241_;
 wire _242_;
 wire _243_;
 wire _244_;
 wire _245_;
 wire _246_;
 wire _247_;
 wire _248_;
 wire _249_;
 wire _250_;
 wire _251_;
 wire _252_;
 wire _253_;
 wire _254_;
 wire _255_;
 wire _256_;
 wire _257_;
 wire _258_;
 wire _259_;
 wire _260_;
 wire _261_;
 wire _262_;
 wire _263_;
 wire _264_;
 wire _265_;
 wire _266_;
 wire _267_;
 wire _268_;
 wire _269_;
 wire _270_;
 wire _271_;
 wire _272_;
 wire _273_;
 wire _274_;
 wire _275_;
 wire _276_;
 wire _277_;
 wire _278_;
 wire _279_;
 wire _280_;
 wire _281_;
 wire _282_;
 wire _283_;
 wire _284_;
 wire _285_;
 wire _286_;
 wire _287_;
 wire _288_;
 wire _289_;
 wire _290_;
 wire _291_;
 wire _292_;
 wire _293_;
 wire _294_;
 wire _295_;
 wire _296_;
 wire _297_;
 wire _298_;
 wire _299_;
 wire _300_;
 wire _301_;
 wire _302_;
 wire _303_;
 wire _304_;
 wire _305_;
 wire _306_;
 wire _307_;
 wire _308_;
 wire _309_;
 wire _310_;
 wire _311_;
 wire _312_;
 wire _313_;
 wire _314_;
 wire _315_;
 wire _316_;
 wire _317_;
 wire _318_;
 wire _319_;
 wire _320_;
 wire _321_;
 wire _322_;
 wire _323_;
 wire _324_;
 wire _325_;
 wire _326_;
 wire _327_;
 wire _328_;
 wire _329_;
 wire _330_;
 wire _331_;
 wire _332_;
 wire _333_;
 wire _334_;
 wire _335_;
 wire _336_;
 wire _337_;
 wire _338_;
 wire _339_;
 wire _340_;
 wire _341_;
 wire _342_;
 wire _343_;
 wire _344_;
 wire _345_;
 wire _346_;
 wire _347_;
 wire _348_;
 wire _349_;
 wire _350_;
 wire _351_;
 wire _352_;
 wire _353_;
 wire _354_;
 wire _355_;
 wire _356_;
 wire _357_;
 wire _358_;
 wire clknet_0_clk;
 wire clknet_3_0__leaf_clk;
 wire clknet_3_1__leaf_clk;
 wire clknet_3_2__leaf_clk;
 wire clknet_3_3__leaf_clk;
 wire clknet_3_4__leaf_clk;
 wire clknet_3_5__leaf_clk;
 wire clknet_3_6__leaf_clk;
 wire clknet_3_7__leaf_clk;
 wire mosi_sync;
 wire [0:0] _359_;
 wire [0:0] _360_;
 wire [7:0] _361_;
 wire [7:0] _362_;
 wire [7:0] _363_;
 wire [7:0] _364_;
 wire [3:0] bit_cnt;
 wire [2:0] cs_ff;
 wire [7:0] duty0;
 wire [7:0] duty1;
 wire [7:0] duty2;
 wire [7:0] duty3;
 wire [0:0] mosi_ff;
 wire [7:0] pwm_cnt;
 wire [7:0] rx_shift;
 wire [2:0] sclk_ff;
 wire [1:0] ss0_ff;
 wire [1:0] ss1_ff;
 wire [1:0] ss_latched;
 wire [6:0] tx_shift;

 INVR00 _365_ (.OUT1(_089_),
    .IN1(bit_cnt[2]));
 INVR00 _366_ (.OUT1(_090_),
    .IN1(rst_n));
 INVR00 _367_ (.OUT1(_091_),
    .IN1(_007_));
 NOR400 _368_ (.OUT1(_092_),
    .IN1(_364_[4]),
    .IN2(_364_[5]),
    .IN3(_364_[6]),
    .IN4(_364_[7]));
 NOR400 _369_ (.OUT1(_093_),
    .IN1(_364_[0]),
    .IN2(_364_[1]),
    .IN3(_364_[2]),
    .IN4(_364_[3]));
 NND200 _370_ (.OUT1(_094_),
    .IN1(_364_[7]),
    .IN2(pwm_cnt[7]));
 AND200 _371_ (.OUT1(_095_),
    .IN1(_364_[6]),
    .IN2(pwm_cnt[6]));
 NOR200 _372_ (.OUT1(_096_),
    .IN1(_364_[6]),
    .IN2(pwm_cnt[6]));
 NND200 _373_ (.OUT1(_097_),
    .IN1(_364_[5]),
    .IN2(pwm_cnt[5]));
 AND200 _374_ (.OUT1(_098_),
    .IN1(_364_[4]),
    .IN2(pwm_cnt[4]));
 NOR200 _375_ (.OUT1(_099_),
    .IN1(_364_[4]),
    .IN2(pwm_cnt[4]));
 NND200 _376_ (.OUT1(_100_),
    .IN1(_364_[3]),
    .IN2(pwm_cnt[3]));
 AND200 _377_ (.OUT1(_101_),
    .IN1(_364_[2]),
    .IN2(pwm_cnt[2]));
 NND200 _378_ (.OUT1(_102_),
    .IN1(_364_[1]),
    .IN2(pwm_cnt[1]));
 OAI400 _379_ (.OUT1(_103_),
    .IN1(pwm_cnt[0]),
    .IN2(_364_[0]),
    .IN3(_364_[1]),
    .IN4(pwm_cnt[1]));
 NOR200 _380_ (.OUT1(_104_),
    .IN1(_364_[2]),
    .IN2(pwm_cnt[2]));
 ADNR00 _381_ (.OUT1(_105_),
    .IN1(_102_),
    .IN2(_103_),
    .IN3(_104_));
 OAI400 _382_ (.OUT1(_106_),
    .IN1(_364_[3]),
    .IN2(pwm_cnt[3]),
    .IN3(_101_),
    .IN4(_105_));
 ADNR00 _383_ (.OUT1(_107_),
    .IN1(_100_),
    .IN2(_106_),
    .IN3(_099_));
 OAI400 _384_ (.OUT1(_108_),
    .IN1(_364_[5]),
    .IN2(pwm_cnt[5]),
    .IN3(_098_),
    .IN4(_107_));
 ADNR00 _385_ (.OUT1(_109_),
    .IN1(_097_),
    .IN2(_108_),
    .IN3(_096_));
 OAI400 _386_ (.OUT1(_110_),
    .IN1(_364_[7]),
    .IN2(pwm_cnt[7]),
    .IN3(_095_),
    .IN4(_109_));
 AOI400 _387_ (.OUT1(_111_),
    .IN1(_092_),
    .IN2(_093_),
    .IN3(_094_),
    .IN4(_110_));
 NOR400 _388_ (.OUT1(_112_),
    .IN1(duty3[3]),
    .IN2(duty3[2]),
    .IN3(duty3[1]),
    .IN4(duty3[0]));
 NOR400 _389_ (.OUT1(_113_),
    .IN1(duty3[7]),
    .IN2(duty3[6]),
    .IN3(duty3[5]),
    .IN4(duty3[4]));
 NND200 _390_ (.OUT1(_114_),
    .IN1(_112_),
    .IN2(_113_));
 NND200 _391_ (.OUT1(_115_),
    .IN1(rst_n),
    .IN2(_114_));
 NOR200 _392_ (.OUT1(_011_),
    .IN1(_111_),
    .IN2(_115_));
 NOR400 _393_ (.OUT1(_116_),
    .IN1(_363_[4]),
    .IN2(_363_[5]),
    .IN3(_363_[6]),
    .IN4(_363_[7]));
 NOR400 _394_ (.OUT1(_117_),
    .IN1(_363_[0]),
    .IN2(_363_[1]),
    .IN3(_363_[2]),
    .IN4(_363_[3]));
 NND200 _395_ (.OUT1(_118_),
    .IN1(_363_[7]),
    .IN2(pwm_cnt[7]));
 AND200 _396_ (.OUT1(_119_),
    .IN1(_363_[6]),
    .IN2(pwm_cnt[6]));
 NOR200 _397_ (.OUT1(_120_),
    .IN1(_363_[6]),
    .IN2(pwm_cnt[6]));
 NND200 _398_ (.OUT1(_121_),
    .IN1(_363_[5]),
    .IN2(pwm_cnt[5]));
 AND200 _399_ (.OUT1(_122_),
    .IN1(_363_[4]),
    .IN2(pwm_cnt[4]));
 NOR200 _400_ (.OUT1(_123_),
    .IN1(_363_[4]),
    .IN2(pwm_cnt[4]));
 NND200 _401_ (.OUT1(_124_),
    .IN1(_363_[3]),
    .IN2(pwm_cnt[3]));
 AND200 _402_ (.OUT1(_125_),
    .IN1(_363_[2]),
    .IN2(pwm_cnt[2]));
 NND200 _403_ (.OUT1(_126_),
    .IN1(_363_[1]),
    .IN2(pwm_cnt[1]));
 OAI400 _404_ (.OUT1(_127_),
    .IN1(pwm_cnt[0]),
    .IN2(_363_[0]),
    .IN3(_363_[1]),
    .IN4(pwm_cnt[1]));
 NOR200 _405_ (.OUT1(_128_),
    .IN1(_363_[2]),
    .IN2(pwm_cnt[2]));
 ADNR00 _406_ (.OUT1(_129_),
    .IN1(_126_),
    .IN2(_127_),
    .IN3(_128_));
 OAI400 _407_ (.OUT1(_130_),
    .IN1(_363_[3]),
    .IN2(pwm_cnt[3]),
    .IN3(_125_),
    .IN4(_129_));
 ADNR00 _408_ (.OUT1(_131_),
    .IN1(_124_),
    .IN2(_130_),
    .IN3(_123_));
 OAI400 _409_ (.OUT1(_132_),
    .IN1(_363_[5]),
    .IN2(pwm_cnt[5]),
    .IN3(_122_),
    .IN4(_131_));
 ADNR00 _410_ (.OUT1(_133_),
    .IN1(_121_),
    .IN2(_132_),
    .IN3(_120_));
 OAI400 _411_ (.OUT1(_134_),
    .IN1(_363_[7]),
    .IN2(pwm_cnt[7]),
    .IN3(_119_),
    .IN4(_133_));
 AOI400 _412_ (.OUT1(_135_),
    .IN1(_116_),
    .IN2(_117_),
    .IN3(_118_),
    .IN4(_134_));
 NOR400 _413_ (.OUT1(_136_),
    .IN1(duty2[3]),
    .IN2(duty2[2]),
    .IN3(duty2[1]),
    .IN4(duty2[0]));
 NOR400 _414_ (.OUT1(_137_),
    .IN1(duty2[7]),
    .IN2(duty2[6]),
    .IN3(duty2[5]),
    .IN4(duty2[4]));
 NND200 _415_ (.OUT1(_138_),
    .IN1(_136_),
    .IN2(_137_));
 NND200 _416_ (.OUT1(_139_),
    .IN1(rst_n),
    .IN2(_138_));
 NOR200 _417_ (.OUT1(_012_),
    .IN1(_135_),
    .IN2(_139_));
 NOR400 _418_ (.OUT1(_140_),
    .IN1(_362_[4]),
    .IN2(_362_[5]),
    .IN3(_362_[6]),
    .IN4(_362_[7]));
 NOR400 _419_ (.OUT1(_141_),
    .IN1(_362_[0]),
    .IN2(_362_[1]),
    .IN3(_362_[2]),
    .IN4(_362_[3]));
 NND200 _420_ (.OUT1(_142_),
    .IN1(_362_[7]),
    .IN2(pwm_cnt[7]));
 AND200 _421_ (.OUT1(_143_),
    .IN1(_362_[6]),
    .IN2(pwm_cnt[6]));
 NOR200 _422_ (.OUT1(_144_),
    .IN1(_362_[6]),
    .IN2(pwm_cnt[6]));
 NND200 _423_ (.OUT1(_145_),
    .IN1(_362_[5]),
    .IN2(pwm_cnt[5]));
 AND200 _424_ (.OUT1(_146_),
    .IN1(_362_[4]),
    .IN2(pwm_cnt[4]));
 NOR200 _425_ (.OUT1(_147_),
    .IN1(_362_[4]),
    .IN2(pwm_cnt[4]));
 NND200 _426_ (.OUT1(_148_),
    .IN1(_362_[3]),
    .IN2(pwm_cnt[3]));
 AND200 _427_ (.OUT1(_149_),
    .IN1(_362_[2]),
    .IN2(pwm_cnt[2]));
 NND200 _428_ (.OUT1(_150_),
    .IN1(_362_[1]),
    .IN2(pwm_cnt[1]));
 OAI400 _429_ (.OUT1(_151_),
    .IN1(pwm_cnt[0]),
    .IN2(_362_[0]),
    .IN3(_362_[1]),
    .IN4(pwm_cnt[1]));
 NOR200 _430_ (.OUT1(_152_),
    .IN1(_362_[2]),
    .IN2(pwm_cnt[2]));
 ADNR00 _431_ (.OUT1(_153_),
    .IN1(_150_),
    .IN2(_151_),
    .IN3(_152_));
 OAI400 _432_ (.OUT1(_154_),
    .IN1(_362_[3]),
    .IN2(pwm_cnt[3]),
    .IN3(_149_),
    .IN4(_153_));
 ADNR00 _433_ (.OUT1(_155_),
    .IN1(_148_),
    .IN2(_154_),
    .IN3(_147_));
 OAI400 _434_ (.OUT1(_156_),
    .IN1(_362_[5]),
    .IN2(pwm_cnt[5]),
    .IN3(_146_),
    .IN4(_155_));
 ADNR00 _435_ (.OUT1(_157_),
    .IN1(_145_),
    .IN2(_156_),
    .IN3(_144_));
 OAI400 _436_ (.OUT1(_158_),
    .IN1(_362_[7]),
    .IN2(pwm_cnt[7]),
    .IN3(_143_),
    .IN4(_157_));
 AOI400 _437_ (.OUT1(_159_),
    .IN1(_140_),
    .IN2(_141_),
    .IN3(_142_),
    .IN4(_158_));
 NOR400 _438_ (.OUT1(_160_),
    .IN1(duty1[3]),
    .IN2(duty1[2]),
    .IN3(duty1[1]),
    .IN4(duty1[0]));
 NOR400 _439_ (.OUT1(_161_),
    .IN1(duty1[7]),
    .IN2(duty1[6]),
    .IN3(duty1[5]),
    .IN4(duty1[4]));
 NND200 _440_ (.OUT1(_162_),
    .IN1(_160_),
    .IN2(_161_));
 NND200 _441_ (.OUT1(_163_),
    .IN1(rst_n),
    .IN2(_162_));
 NOR200 _442_ (.OUT1(_013_),
    .IN1(_159_),
    .IN2(_163_));
 AND200 _443_ (.OUT1(_014_),
    .IN1(ss[1]),
    .IN2(rst_n));
 AND200 _444_ (.OUT1(_015_),
    .IN1(rst_n),
    .IN2(ss1_ff[0]));
 AND200 _445_ (.OUT1(_016_),
    .IN1(rst_n),
    .IN2(_360_[0]));
 ORND00 _446_ (.OUT1(_164_),
    .IN1(pwm_cnt[0]),
    .IN2(pwm_cnt[1]),
    .IN3(rst_n));
 ADNR00 _447_ (.OUT1(_017_),
    .IN1(pwm_cnt[0]),
    .IN2(pwm_cnt[1]),
    .IN3(_164_));
 AND300 _448_ (.OUT1(_165_),
    .IN1(pwm_cnt[0]),
    .IN2(pwm_cnt[1]),
    .IN3(pwm_cnt[2]));
 ADNR00 _449_ (.OUT1(_166_),
    .IN1(pwm_cnt[0]),
    .IN2(pwm_cnt[1]),
    .IN3(pwm_cnt[2]));
 NOR300 _450_ (.OUT1(_018_),
    .IN1(_090_),
    .IN2(_165_),
    .IN3(_166_));
 AND200 _451_ (.OUT1(_167_),
    .IN1(pwm_cnt[3]),
    .IN2(_165_));
 ORND00 _452_ (.OUT1(_168_),
    .IN1(pwm_cnt[3]),
    .IN2(_165_),
    .IN3(rst_n));
 NOR200 _453_ (.OUT1(_019_),
    .IN1(_167_),
    .IN2(_168_));
 AND200 _454_ (.OUT1(_169_),
    .IN1(pwm_cnt[4]),
    .IN2(_167_));
 ORND00 _455_ (.OUT1(_170_),
    .IN1(pwm_cnt[4]),
    .IN2(_167_),
    .IN3(rst_n));
 NOR200 _456_ (.OUT1(_020_),
    .IN1(_169_),
    .IN2(_170_));
 AND200 _457_ (.OUT1(_171_),
    .IN1(pwm_cnt[5]),
    .IN2(_169_));
 ORND00 _458_ (.OUT1(_172_),
    .IN1(pwm_cnt[5]),
    .IN2(_169_),
    .IN3(rst_n));
 NOR200 _459_ (.OUT1(_021_),
    .IN1(_171_),
    .IN2(_172_));
 NND200 _460_ (.OUT1(_173_),
    .IN1(pwm_cnt[6]),
    .IN2(_171_));
 OR2100 _461_ (.OUT1(_174_),
    .IN1(pwm_cnt[6]),
    .IN2(_171_));
 AND300 _462_ (.OUT1(_022_),
    .IN1(rst_n),
    .IN2(_173_),
    .IN3(_174_));
 XOR200 _463_ (.OUT1(_175_),
    .IN1(pwm_cnt[7]),
    .IN2(_173_));
 NOR200 _464_ (.OUT1(_023_),
    .IN1(_090_),
    .IN2(_175_));
 NOR400 _465_ (.OUT1(_176_),
    .IN1(_361_[4]),
    .IN2(_361_[5]),
    .IN3(_361_[6]),
    .IN4(_361_[7]));
 NOR400 _466_ (.OUT1(_177_),
    .IN1(_361_[0]),
    .IN2(_361_[1]),
    .IN3(_361_[2]),
    .IN4(_361_[3]));
 NND200 _467_ (.OUT1(_178_),
    .IN1(_361_[7]),
    .IN2(pwm_cnt[7]));
 AND200 _468_ (.OUT1(_179_),
    .IN1(_361_[6]),
    .IN2(pwm_cnt[6]));
 NOR200 _469_ (.OUT1(_180_),
    .IN1(_361_[6]),
    .IN2(pwm_cnt[6]));
 NND200 _470_ (.OUT1(_181_),
    .IN1(_361_[5]),
    .IN2(pwm_cnt[5]));
 AND200 _471_ (.OUT1(_182_),
    .IN1(_361_[4]),
    .IN2(pwm_cnt[4]));
 NOR200 _472_ (.OUT1(_183_),
    .IN1(_361_[4]),
    .IN2(pwm_cnt[4]));
 NND200 _473_ (.OUT1(_184_),
    .IN1(_361_[3]),
    .IN2(pwm_cnt[3]));
 AND200 _474_ (.OUT1(_185_),
    .IN1(_361_[2]),
    .IN2(pwm_cnt[2]));
 NND200 _475_ (.OUT1(_186_),
    .IN1(_361_[1]),
    .IN2(pwm_cnt[1]));
 OAI400 _476_ (.OUT1(_187_),
    .IN1(pwm_cnt[0]),
    .IN2(_361_[0]),
    .IN3(_361_[1]),
    .IN4(pwm_cnt[1]));
 NOR200 _477_ (.OUT1(_188_),
    .IN1(_361_[2]),
    .IN2(pwm_cnt[2]));
 ADNR00 _478_ (.OUT1(_189_),
    .IN1(_186_),
    .IN2(_187_),
    .IN3(_188_));
 OAI400 _479_ (.OUT1(_190_),
    .IN1(_361_[3]),
    .IN2(pwm_cnt[3]),
    .IN3(_185_),
    .IN4(_189_));
 ADNR00 _480_ (.OUT1(_191_),
    .IN1(_184_),
    .IN2(_190_),
    .IN3(_183_));
 OAI400 _481_ (.OUT1(_192_),
    .IN1(_361_[5]),
    .IN2(pwm_cnt[5]),
    .IN3(_182_),
    .IN4(_191_));
 ADNR00 _482_ (.OUT1(_193_),
    .IN1(_181_),
    .IN2(_192_),
    .IN3(_180_));
 OAI400 _483_ (.OUT1(_194_),
    .IN1(_361_[7]),
    .IN2(pwm_cnt[7]),
    .IN3(_179_),
    .IN4(_193_));
 AOI400 _484_ (.OUT1(_195_),
    .IN1(_176_),
    .IN2(_177_),
    .IN3(_178_),
    .IN4(_194_));
 NOR400 _485_ (.OUT1(_196_),
    .IN1(duty0[3]),
    .IN2(duty0[2]),
    .IN3(duty0[1]),
    .IN4(duty0[0]));
 NOR400 _486_ (.OUT1(_197_),
    .IN1(duty0[7]),
    .IN2(duty0[6]),
    .IN3(duty0[5]),
    .IN4(duty0[4]));
 NND200 _487_ (.OUT1(_198_),
    .IN1(_196_),
    .IN2(_197_));
 NND200 _488_ (.OUT1(_199_),
    .IN1(rst_n),
    .IN2(_198_));
 NOR200 _489_ (.OUT1(_024_),
    .IN1(_195_),
    .IN2(_199_));
 AND200 _490_ (.OUT1(_025_),
    .IN1(rst_n),
    .IN2(spi_sclk));
 AND200 _491_ (.OUT1(_026_),
    .IN1(rst_n),
    .IN2(sclk_ff[0]));
 AND200 _492_ (.OUT1(_027_),
    .IN1(rst_n),
    .IN2(sclk_ff[1]));
 OR2100 _493_ (.OUT1(_028_),
    .IN1(_090_),
    .IN2(spi_cs_n));
 OR2100 _494_ (.OUT1(_029_),
    .IN1(_090_),
    .IN2(cs_ff[0]));
 OR2100 _495_ (.OUT1(_030_),
    .IN1(_090_),
    .IN2(cs_ff[1]));
 AND200 _496_ (.OUT1(_031_),
    .IN1(rst_n),
    .IN2(spi_mosi));
 AND200 _497_ (.OUT1(_032_),
    .IN1(rst_n),
    .IN2(mosi_ff[0]));
 AND200 _498_ (.OUT1(_033_),
    .IN1(rst_n),
    .IN2(ss[0]));
 AND200 _499_ (.OUT1(_034_),
    .IN1(rst_n),
    .IN2(ss0_ff[0]));
 NOR200 _500_ (.OUT1(_200_),
    .IN1(cs_ff[2]),
    .IN2(_007_));
 NOR200 _501_ (.OUT1(_201_),
    .IN1(cs_ff[1]),
    .IN2(_006_));
 OR2100 _502_ (.OUT1(_202_),
    .IN1(cs_ff[1]),
    .IN2(_006_));
 NOR300 _503_ (.OUT1(_203_),
    .IN1(_007_),
    .IN2(_200_),
    .IN3(_201_));
 OR2100 _504_ (.OUT1(_204_),
    .IN1(sclk_ff[1]),
    .IN2(_008_));
 NOR300 _505_ (.OUT1(_205_),
    .IN1(cs_ff[1]),
    .IN2(_200_),
    .IN3(_201_));
 ADNR00 _506_ (.OUT1(_206_),
    .IN1(_204_),
    .IN2(_205_),
    .IN3(_203_));
 NND200 _507_ (.OUT1(_207_),
    .IN1(tx_shift[6]),
    .IN2(_205_));
 NOR200 _508_ (.OUT1(_208_),
    .IN1(ss1_ff[1]),
    .IN2(ss0_ff[1]));
 NOR200 _509_ (.OUT1(_209_),
    .IN1(ss1_ff[1]),
    .IN2(_005_));
 NOR200 _510_ (.OUT1(_210_),
    .IN1(_005_),
    .IN2(_010_));
 NOR200 _511_ (.OUT1(_211_),
    .IN1(ss0_ff[1]),
    .IN2(_010_));
 AOI400 _512_ (.OUT1(_212_),
    .IN1(duty1[7]),
    .IN2(_209_),
    .IN3(_211_),
    .IN4(duty2[7]));
 AOI400 _513_ (.OUT1(_213_),
    .IN1(duty0[7]),
    .IN2(_208_),
    .IN3(_210_),
    .IN4(duty3[7]));
 AND200 _514_ (.OUT1(_214_),
    .IN1(_212_),
    .IN2(_213_));
 OAI400 _515_ (.OUT1(_215_),
    .IN1(_204_),
    .IN2(_207_),
    .IN3(_214_),
    .IN4(_202_));
 MX2100 _516_ (.S(_206_),
    .D0(spi_miso),
    .OUT1(_216_),
    .D1(_215_));
 NOR200 _517_ (.OUT1(_035_),
    .IN1(_090_),
    .IN2(_216_));
 NOR200 _518_ (.OUT1(_217_),
    .IN1(bit_cnt[1]),
    .IN2(bit_cnt[0]));
 NOR200 _519_ (.OUT1(_218_),
    .IN1(bit_cnt[2]),
    .IN2(_002_));
 NND300 _520_ (.OUT1(_219_),
    .IN1(_200_),
    .IN2(_217_),
    .IN3(_218_));
 OR2100 _521_ (.OUT1(_220_),
    .IN1(ss_latched[1]),
    .IN2(_201_));
 OR3100 _522_ (.OUT1(_221_),
    .IN1(ss_latched[0]),
    .IN2(_219_),
    .IN3(_220_));
 MX2100 _523_ (.S(_221_),
    .D0(rx_shift[0]),
    .OUT1(_222_),
    .D1(duty0[0]));
 NOR200 _524_ (.OUT1(_036_),
    .IN1(_090_),
    .IN2(_222_));
 MX2100 _525_ (.S(_221_),
    .D0(rx_shift[1]),
    .OUT1(_223_),
    .D1(duty0[1]));
 NOR200 _526_ (.OUT1(_037_),
    .IN1(_090_),
    .IN2(_223_));
 MX2100 _527_ (.S(_221_),
    .D0(rx_shift[2]),
    .OUT1(_224_),
    .D1(duty0[2]));
 NOR200 _528_ (.OUT1(_038_),
    .IN1(_090_),
    .IN2(_224_));
 MX2100 _529_ (.S(_221_),
    .D0(rx_shift[3]),
    .OUT1(_225_),
    .D1(duty0[3]));
 NOR200 _530_ (.OUT1(_039_),
    .IN1(_090_),
    .IN2(_225_));
 MX2100 _531_ (.S(_221_),
    .D0(rx_shift[4]),
    .OUT1(_226_),
    .D1(duty0[4]));
 NOR200 _532_ (.OUT1(_040_),
    .IN1(_090_),
    .IN2(_226_));
 MX2100 _533_ (.S(_221_),
    .D0(rx_shift[5]),
    .OUT1(_227_),
    .D1(duty0[5]));
 NOR200 _534_ (.OUT1(_041_),
    .IN1(_090_),
    .IN2(_227_));
 MX2100 _535_ (.S(_221_),
    .D0(rx_shift[6]),
    .OUT1(_228_),
    .D1(duty0[6]));
 NOR200 _536_ (.OUT1(_042_),
    .IN1(_090_),
    .IN2(_228_));
 MX2100 _537_ (.S(_221_),
    .D0(rx_shift[7]),
    .OUT1(_229_),
    .D1(duty0[7]));
 NOR200 _538_ (.OUT1(_043_),
    .IN1(_090_),
    .IN2(_229_));
 OR3100 _539_ (.OUT1(_230_),
    .IN1(_001_),
    .IN2(_219_),
    .IN3(_220_));
 MX2100 _540_ (.S(_230_),
    .D0(rx_shift[0]),
    .OUT1(_231_),
    .D1(duty1[0]));
 NOR200 _541_ (.OUT1(_044_),
    .IN1(_090_),
    .IN2(_231_));
 MX2100 _542_ (.S(_230_),
    .D0(rx_shift[1]),
    .OUT1(_232_),
    .D1(duty1[1]));
 NOR200 _543_ (.OUT1(_045_),
    .IN1(_090_),
    .IN2(_232_));
 MX2100 _544_ (.S(_230_),
    .D0(rx_shift[2]),
    .OUT1(_233_),
    .D1(duty1[2]));
 NOR200 _545_ (.OUT1(_046_),
    .IN1(_090_),
    .IN2(_233_));
 MX2100 _546_ (.S(_230_),
    .D0(rx_shift[3]),
    .OUT1(_234_),
    .D1(duty1[3]));
 NOR200 _547_ (.OUT1(_047_),
    .IN1(_090_),
    .IN2(_234_));
 MX2100 _548_ (.S(_230_),
    .D0(rx_shift[4]),
    .OUT1(_235_),
    .D1(duty1[4]));
 NOR200 _549_ (.OUT1(_048_),
    .IN1(_090_),
    .IN2(_235_));
 MX2100 _550_ (.S(_230_),
    .D0(rx_shift[5]),
    .OUT1(_236_),
    .D1(duty1[5]));
 NOR200 _551_ (.OUT1(_049_),
    .IN1(_090_),
    .IN2(_236_));
 MX2100 _552_ (.S(_230_),
    .D0(rx_shift[6]),
    .OUT1(_237_),
    .D1(duty1[6]));
 NOR200 _553_ (.OUT1(_050_),
    .IN1(_090_),
    .IN2(_237_));
 MX2100 _554_ (.S(_230_),
    .D0(rx_shift[7]),
    .OUT1(_238_),
    .D1(duty1[7]));
 NOR200 _555_ (.OUT1(_051_),
    .IN1(_090_),
    .IN2(_238_));
 OR4100 _556_ (.OUT1(_239_),
    .IN1(ss_latched[0]),
    .IN2(_000_),
    .IN3(_201_),
    .IN4(_219_));
 MX2100 _557_ (.S(_239_),
    .D0(rx_shift[0]),
    .OUT1(_240_),
    .D1(duty2[0]));
 NOR200 _558_ (.OUT1(_052_),
    .IN1(_090_),
    .IN2(_240_));
 MX2100 _559_ (.S(_239_),
    .D0(rx_shift[1]),
    .OUT1(_241_),
    .D1(duty2[1]));
 NOR200 _560_ (.OUT1(_053_),
    .IN1(_090_),
    .IN2(_241_));
 MX2100 _561_ (.S(_239_),
    .D0(rx_shift[2]),
    .OUT1(_242_),
    .D1(duty2[2]));
 NOR200 _562_ (.OUT1(_054_),
    .IN1(_090_),
    .IN2(_242_));
 MX2100 _563_ (.S(_239_),
    .D0(rx_shift[3]),
    .OUT1(_243_),
    .D1(duty2[3]));
 NOR200 _564_ (.OUT1(_055_),
    .IN1(_090_),
    .IN2(_243_));
 MX2100 _565_ (.S(_239_),
    .D0(rx_shift[4]),
    .OUT1(_244_),
    .D1(duty2[4]));
 NOR200 _566_ (.OUT1(_056_),
    .IN1(_090_),
    .IN2(_244_));
 MX2100 _567_ (.S(_239_),
    .D0(rx_shift[5]),
    .OUT1(_245_),
    .D1(duty2[5]));
 NOR200 _568_ (.OUT1(_057_),
    .IN1(_090_),
    .IN2(_245_));
 MX2100 _569_ (.S(_239_),
    .D0(rx_shift[6]),
    .OUT1(_246_),
    .D1(duty2[6]));
 NOR200 _570_ (.OUT1(_058_),
    .IN1(_090_),
    .IN2(_246_));
 MX2100 _571_ (.S(_239_),
    .D0(rx_shift[7]),
    .OUT1(_247_),
    .D1(duty2[7]));
 NOR200 _572_ (.OUT1(_059_),
    .IN1(_090_),
    .IN2(_247_));
 OR4100 _573_ (.OUT1(_248_),
    .IN1(_001_),
    .IN2(_000_),
    .IN3(_201_),
    .IN4(_219_));
 MX2100 _574_ (.S(_248_),
    .D0(rx_shift[0]),
    .OUT1(_249_),
    .D1(duty3[0]));
 NOR200 _575_ (.OUT1(_060_),
    .IN1(_090_),
    .IN2(_249_));
 MX2100 _576_ (.S(_248_),
    .D0(rx_shift[1]),
    .OUT1(_250_),
    .D1(duty3[1]));
 NOR200 _577_ (.OUT1(_061_),
    .IN1(_090_),
    .IN2(_250_));
 MX2100 _578_ (.S(_248_),
    .D0(rx_shift[2]),
    .OUT1(_251_),
    .D1(duty3[2]));
 NOR200 _579_ (.OUT1(_062_),
    .IN1(_090_),
    .IN2(_251_));
 MX2100 _580_ (.S(_248_),
    .D0(rx_shift[3]),
    .OUT1(_252_),
    .D1(duty3[3]));
 NOR200 _581_ (.OUT1(_063_),
    .IN1(_090_),
    .IN2(_252_));
 MX2100 _582_ (.S(_248_),
    .D0(rx_shift[4]),
    .OUT1(_253_),
    .D1(duty3[4]));
 NOR200 _583_ (.OUT1(_064_),
    .IN1(_090_),
    .IN2(_253_));
 MX2100 _584_ (.S(_248_),
    .D0(rx_shift[5]),
    .OUT1(_254_),
    .D1(duty3[5]));
 NOR200 _585_ (.OUT1(_065_),
    .IN1(_090_),
    .IN2(_254_));
 MX2100 _586_ (.S(_248_),
    .D0(rx_shift[6]),
    .OUT1(_255_),
    .D1(duty3[6]));
 NOR200 _587_ (.OUT1(_066_),
    .IN1(_090_),
    .IN2(_255_));
 MX2100 _588_ (.S(_248_),
    .D0(rx_shift[7]),
    .OUT1(_256_),
    .D1(duty3[7]));
 NOR200 _589_ (.OUT1(_067_),
    .IN1(_090_),
    .IN2(_256_));
 NND200 _590_ (.OUT1(_257_),
    .IN1(rst_n),
    .IN2(_202_));
 NOR300 _591_ (.OUT1(_258_),
    .IN1(sclk_ff[2]),
    .IN2(_009_),
    .IN3(_091_));
 INVR00 _592_ (.OUT1(_259_),
    .IN1(_258_));
 MX2100 _593_ (.S(_258_),
    .D0(rx_shift[0]),
    .OUT1(_260_),
    .D1(mosi_sync));
 NOR200 _594_ (.OUT1(_068_),
    .IN1(_257_),
    .IN2(_260_));
 MX2100 _595_ (.S(_258_),
    .D0(rx_shift[1]),
    .OUT1(_261_),
    .D1(rx_shift[0]));
 NOR200 _596_ (.OUT1(_069_),
    .IN1(_257_),
    .IN2(_261_));
 MX2100 _597_ (.S(_258_),
    .D0(rx_shift[2]),
    .OUT1(_262_),
    .D1(rx_shift[1]));
 NOR200 _598_ (.OUT1(_070_),
    .IN1(_257_),
    .IN2(_262_));
 MX2100 _599_ (.S(_258_),
    .D0(rx_shift[3]),
    .OUT1(_263_),
    .D1(rx_shift[2]));
 NOR200 _600_ (.OUT1(_071_),
    .IN1(_257_),
    .IN2(_263_));
 MX2100 _601_ (.S(_258_),
    .D0(rx_shift[4]),
    .OUT1(_264_),
    .D1(rx_shift[3]));
 NOR200 _602_ (.OUT1(_072_),
    .IN1(_257_),
    .IN2(_264_));
 MX2100 _603_ (.S(_258_),
    .D0(rx_shift[5]),
    .OUT1(_265_),
    .D1(rx_shift[4]));
 NOR200 _604_ (.OUT1(_073_),
    .IN1(_257_),
    .IN2(_265_));
 MX2100 _605_ (.S(_258_),
    .D0(rx_shift[6]),
    .OUT1(_266_),
    .D1(rx_shift[5]));
 NOR200 _606_ (.OUT1(_074_),
    .IN1(_257_),
    .IN2(_266_));
 MX2100 _607_ (.S(_258_),
    .D0(rx_shift[7]),
    .OUT1(_267_),
    .D1(rx_shift[6]));
 NOR200 _608_ (.OUT1(_075_),
    .IN1(_257_),
    .IN2(_267_));
 AOI400 _609_ (.OUT1(_268_),
    .IN1(_091_),
    .IN2(_202_),
    .IN3(_204_),
    .IN4(_205_));
 INVR00 _610_ (.OUT1(_269_),
    .IN1(_268_));
 AOI400 _611_ (.OUT1(_270_),
    .IN1(duty1[0]),
    .IN2(_209_),
    .IN3(_210_),
    .IN4(duty3[0]));
 AOI400 _612_ (.OUT1(_271_),
    .IN1(duty0[0]),
    .IN2(_208_),
    .IN3(_211_),
    .IN4(duty2[0]));
 NND200 _613_ (.OUT1(_272_),
    .IN1(_270_),
    .IN2(_271_));
 AOI400 _614_ (.OUT1(_273_),
    .IN1(tx_shift[0]),
    .IN2(_269_),
    .IN3(_272_),
    .IN4(_201_));
 NOR200 _615_ (.OUT1(_076_),
    .IN1(_090_),
    .IN2(_273_));
 NND200 _616_ (.OUT1(_274_),
    .IN1(tx_shift[0]),
    .IN2(_205_));
 AOI400 _617_ (.OUT1(_275_),
    .IN1(duty1[1]),
    .IN2(_209_),
    .IN3(_211_),
    .IN4(duty2[1]));
 AOI400 _618_ (.OUT1(_276_),
    .IN1(duty0[1]),
    .IN2(_208_),
    .IN3(_210_),
    .IN4(duty3[1]));
 AND200 _619_ (.OUT1(_277_),
    .IN1(_275_),
    .IN2(_276_));
 OAI400 _620_ (.OUT1(_278_),
    .IN1(_204_),
    .IN2(_274_),
    .IN3(_277_),
    .IN4(_202_));
 MX2100 _621_ (.S(_269_),
    .D0(_278_),
    .OUT1(_279_),
    .D1(tx_shift[1]));
 NOR200 _622_ (.OUT1(_077_),
    .IN1(_090_),
    .IN2(_279_));
 NND200 _623_ (.OUT1(_280_),
    .IN1(tx_shift[1]),
    .IN2(_205_));
 AOI400 _624_ (.OUT1(_281_),
    .IN1(duty1[2]),
    .IN2(_209_),
    .IN3(_211_),
    .IN4(duty2[2]));
 AOI400 _625_ (.OUT1(_282_),
    .IN1(duty0[2]),
    .IN2(_208_),
    .IN3(_210_),
    .IN4(duty3[2]));
 AND200 _626_ (.OUT1(_283_),
    .IN1(_281_),
    .IN2(_282_));
 OAI400 _627_ (.OUT1(_284_),
    .IN1(_204_),
    .IN2(_280_),
    .IN3(_283_),
    .IN4(_202_));
 MX2100 _628_ (.S(_269_),
    .D0(_284_),
    .OUT1(_285_),
    .D1(tx_shift[2]));
 NOR200 _629_ (.OUT1(_078_),
    .IN1(_090_),
    .IN2(_285_));
 NND200 _630_ (.OUT1(_286_),
    .IN1(tx_shift[2]),
    .IN2(_205_));
 AOI400 _631_ (.OUT1(_287_),
    .IN1(duty1[3]),
    .IN2(_209_),
    .IN3(_211_),
    .IN4(duty2[3]));
 AOI400 _632_ (.OUT1(_288_),
    .IN1(duty0[3]),
    .IN2(_208_),
    .IN3(_210_),
    .IN4(duty3[3]));
 AND200 _633_ (.OUT1(_289_),
    .IN1(_287_),
    .IN2(_288_));
 OAI400 _634_ (.OUT1(_290_),
    .IN1(_204_),
    .IN2(_286_),
    .IN3(_289_),
    .IN4(_202_));
 MX2100 _635_ (.S(_269_),
    .D0(_290_),
    .OUT1(_291_),
    .D1(tx_shift[3]));
 NOR200 _636_ (.OUT1(_079_),
    .IN1(_090_),
    .IN2(_291_));
 NND200 _637_ (.OUT1(_292_),
    .IN1(tx_shift[3]),
    .IN2(_205_));
 AOI400 _638_ (.OUT1(_293_),
    .IN1(duty1[4]),
    .IN2(_209_),
    .IN3(_211_),
    .IN4(duty2[4]));
 AOI400 _639_ (.OUT1(_294_),
    .IN1(duty0[4]),
    .IN2(_208_),
    .IN3(_210_),
    .IN4(duty3[4]));
 AND200 _640_ (.OUT1(_295_),
    .IN1(_293_),
    .IN2(_294_));
 OAI400 _641_ (.OUT1(_296_),
    .IN1(_204_),
    .IN2(_292_),
    .IN3(_295_),
    .IN4(_202_));
 MX2100 _642_ (.S(_269_),
    .D0(_296_),
    .OUT1(_297_),
    .D1(tx_shift[4]));
 NOR200 _643_ (.OUT1(_080_),
    .IN1(_090_),
    .IN2(_297_));
 NND200 _644_ (.OUT1(_298_),
    .IN1(tx_shift[4]),
    .IN2(_205_));
 AOI400 _645_ (.OUT1(_299_),
    .IN1(duty1[5]),
    .IN2(_209_),
    .IN3(_211_),
    .IN4(duty2[5]));
 AOI400 _646_ (.OUT1(_300_),
    .IN1(duty0[5]),
    .IN2(_208_),
    .IN3(_210_),
    .IN4(duty3[5]));
 AND200 _647_ (.OUT1(_301_),
    .IN1(_299_),
    .IN2(_300_));
 OAI400 _648_ (.OUT1(_302_),
    .IN1(_204_),
    .IN2(_298_),
    .IN3(_301_),
    .IN4(_202_));
 MX2100 _649_ (.S(_269_),
    .D0(_302_),
    .OUT1(_303_),
    .D1(tx_shift[5]));
 NOR200 _650_ (.OUT1(_081_),
    .IN1(_090_),
    .IN2(_303_));
 NND200 _651_ (.OUT1(_304_),
    .IN1(tx_shift[5]),
    .IN2(_205_));
 AOI400 _652_ (.OUT1(_305_),
    .IN1(duty1[6]),
    .IN2(_209_),
    .IN3(_211_),
    .IN4(duty2[6]));
 AOI400 _653_ (.OUT1(_306_),
    .IN1(duty0[6]),
    .IN2(_208_),
    .IN3(_210_),
    .IN4(duty3[6]));
 AND200 _654_ (.OUT1(_307_),
    .IN1(_305_),
    .IN2(_306_));
 OAI400 _655_ (.OUT1(_308_),
    .IN1(_204_),
    .IN2(_304_),
    .IN3(_307_),
    .IN4(_202_));
 MX2100 _656_ (.S(_269_),
    .D0(_308_),
    .OUT1(_309_),
    .D1(tx_shift[6]));
 NOR200 _657_ (.OUT1(_082_),
    .IN1(_090_),
    .IN2(_309_));
 OR3100 _658_ (.OUT1(_310_),
    .IN1(_090_),
    .IN2(_200_),
    .IN3(_201_));
 NOR400 _659_ (.OUT1(_311_),
    .IN1(_359_[0]),
    .IN2(_002_),
    .IN3(_004_),
    .IN4(_003_));
 NOR200 _660_ (.OUT1(_312_),
    .IN1(_259_),
    .IN2(_311_));
 MX2100 _661_ (.S(_312_),
    .D0(bit_cnt[0]),
    .OUT1(_313_),
    .D1(_359_[0]));
 NOR200 _662_ (.OUT1(_083_),
    .IN1(_310_),
    .IN2(_313_));
 AND200 _663_ (.OUT1(_314_),
    .IN1(bit_cnt[1]),
    .IN2(bit_cnt[0]));
 NOR200 _664_ (.OUT1(_315_),
    .IN1(_217_),
    .IN2(_314_));
 MX2100 _665_ (.S(_312_),
    .D0(bit_cnt[1]),
    .OUT1(_316_),
    .D1(_315_));
 NOR200 _666_ (.OUT1(_084_),
    .IN1(_310_),
    .IN2(_316_));
 NND200 _667_ (.OUT1(_317_),
    .IN1(_312_),
    .IN2(_314_));
 OR2100 _668_ (.OUT1(_318_),
    .IN1(_089_),
    .IN2(_317_));
 NND200 _669_ (.OUT1(_319_),
    .IN1(_089_),
    .IN2(_317_));
 NND200 _670_ (.OUT1(_320_),
    .IN1(_318_),
    .IN2(_319_));
 NOR200 _671_ (.OUT1(_085_),
    .IN1(_310_),
    .IN2(_320_));
 XOR200 _672_ (.OUT1(_321_),
    .IN1(bit_cnt[3]),
    .IN2(_318_));
 NOR200 _673_ (.OUT1(_086_),
    .IN1(_310_),
    .IN2(_321_));
 NOR200 _674_ (.OUT1(_322_),
    .IN1(ss0_ff[1]),
    .IN2(_202_));
 ORND00 _675_ (.OUT1(_323_),
    .IN1(ss_latched[0]),
    .IN2(_201_),
    .IN3(rst_n));
 NOR200 _676_ (.OUT1(_087_),
    .IN1(_322_),
    .IN2(_323_));
 NOR200 _677_ (.OUT1(_324_),
    .IN1(ss1_ff[1]),
    .IN2(_202_));
 NND200 _678_ (.OUT1(_325_),
    .IN1(rst_n),
    .IN2(_220_));
 NOR200 _679_ (.OUT1(_088_),
    .IN1(_324_),
    .IN2(_325_));
 DFFL11 _680_ (.Q(pwm_out[3]),
    .C(clknet_3_0__leaf_clk),
    .D(_011_),
    .QB(_358_));
 DFFL11 _681_ (.Q(pwm_out[2]),
    .C(clknet_3_0__leaf_clk),
    .D(_012_),
    .QB(_357_));
 DFFL11 _682_ (.Q(pwm_out[1]),
    .C(clknet_3_0__leaf_clk),
    .D(_013_),
    .QB(_356_));
 DFFL11 _683_ (.Q(ss1_ff[0]),
    .C(clknet_3_0__leaf_clk),
    .D(_014_),
    .QB(_355_));
 DFFL11 _684_ (.Q(ss1_ff[1]),
    .C(clknet_3_1__leaf_clk),
    .D(_015_),
    .QB(_010_));
 DFFL11 _685_ (.Q(pwm_cnt[0]),
    .C(clknet_3_6__leaf_clk),
    .D(_016_),
    .QB(_360_[0]));
 DFFL11 _686_ (.Q(pwm_cnt[1]),
    .C(clknet_3_7__leaf_clk),
    .D(_017_),
    .QB(_354_));
 DFFL11 _687_ (.Q(pwm_cnt[2]),
    .C(clknet_3_6__leaf_clk),
    .D(_018_),
    .QB(_353_));
 DFFL11 _688_ (.Q(pwm_cnt[3]),
    .C(clknet_3_6__leaf_clk),
    .D(_019_),
    .QB(_352_));
 DFFL11 _689_ (.Q(pwm_cnt[4]),
    .C(clknet_3_3__leaf_clk),
    .D(_020_),
    .QB(_351_));
 DFFL11 _690_ (.Q(pwm_cnt[5]),
    .C(clknet_3_2__leaf_clk),
    .D(_021_),
    .QB(_350_));
 DFFL11 _691_ (.Q(pwm_cnt[6]),
    .C(clknet_3_2__leaf_clk),
    .D(_022_),
    .QB(_349_));
 DFFL11 _692_ (.Q(pwm_cnt[7]),
    .C(clknet_3_2__leaf_clk),
    .D(_023_),
    .QB(_348_));
 DFFL11 _693_ (.Q(pwm_out[0]),
    .C(clknet_3_0__leaf_clk),
    .D(_024_),
    .QB(_347_));
 DFFL11 _694_ (.Q(sclk_ff[0]),
    .C(clknet_3_0__leaf_clk),
    .D(_025_),
    .QB(_346_));
 DFFL11 _695_ (.Q(sclk_ff[1]),
    .C(clknet_3_0__leaf_clk),
    .D(_026_),
    .QB(_009_));
 DFFL11 _696_ (.Q(sclk_ff[2]),
    .C(clknet_3_1__leaf_clk),
    .D(_027_),
    .QB(_008_));
 DFFL11 _697_ (.Q(cs_ff[0]),
    .C(clknet_3_0__leaf_clk),
    .D(_028_),
    .QB(_345_));
 DFFL11 _698_ (.Q(cs_ff[1]),
    .C(clknet_3_1__leaf_clk),
    .D(_029_),
    .QB(_007_));
 DFFL11 _699_ (.Q(cs_ff[2]),
    .C(clknet_3_4__leaf_clk),
    .D(_030_),
    .QB(_006_));
 DFFL11 _700_ (.Q(mosi_ff[0]),
    .C(clknet_3_0__leaf_clk),
    .D(_031_),
    .QB(_344_));
 DFFL11 _701_ (.Q(mosi_sync),
    .C(clknet_3_0__leaf_clk),
    .D(_032_),
    .QB(_343_));
 DFFL11 _702_ (.Q(ss0_ff[0]),
    .C(clknet_3_0__leaf_clk),
    .D(_033_),
    .QB(_342_));
 DFFL11 _703_ (.Q(ss0_ff[1]),
    .C(clknet_3_1__leaf_clk),
    .D(_034_),
    .QB(_005_));
 DFFL11 _704_ (.Q(spi_miso),
    .C(clknet_3_1__leaf_clk),
    .D(_035_),
    .QB(_341_));
 DFFL11 _705_ (.Q(duty0[0]),
    .C(clknet_3_6__leaf_clk),
    .D(_036_),
    .QB(_361_[0]));
 DFFL11 _706_ (.Q(duty0[1]),
    .C(clknet_3_6__leaf_clk),
    .D(_037_),
    .QB(_361_[1]));
 DFFL11 _707_ (.Q(duty0[2]),
    .C(clknet_3_6__leaf_clk),
    .D(_038_),
    .QB(_361_[2]));
 DFFL11 _708_ (.Q(duty0[3]),
    .C(clknet_3_6__leaf_clk),
    .D(_039_),
    .QB(_361_[3]));
 DFFL11 _709_ (.Q(duty0[4]),
    .C(clknet_3_3__leaf_clk),
    .D(_040_),
    .QB(_361_[4]));
 DFFL11 _710_ (.Q(duty0[5]),
    .C(clknet_3_2__leaf_clk),
    .D(_041_),
    .QB(_361_[5]));
 DFFL11 _711_ (.Q(duty0[6]),
    .C(clknet_3_2__leaf_clk),
    .D(_042_),
    .QB(_361_[6]));
 DFFL11 _712_ (.Q(duty0[7]),
    .C(clknet_3_2__leaf_clk),
    .D(_043_),
    .QB(_361_[7]));
 DFFL11 _713_ (.Q(duty1[0]),
    .C(clknet_3_7__leaf_clk),
    .D(_044_),
    .QB(_362_[0]));
 DFFL11 _714_ (.Q(duty1[1]),
    .C(clknet_3_7__leaf_clk),
    .D(_045_),
    .QB(_362_[1]));
 DFFL11 _715_ (.Q(duty1[2]),
    .C(clknet_3_7__leaf_clk),
    .D(_046_),
    .QB(_362_[2]));
 DFFL11 _716_ (.Q(duty1[3]),
    .C(clknet_3_7__leaf_clk),
    .D(_047_),
    .QB(_362_[3]));
 DFFL11 _717_ (.Q(duty1[4]),
    .C(clknet_3_3__leaf_clk),
    .D(_048_),
    .QB(_362_[4]));
 DFFL11 _718_ (.Q(duty1[5]),
    .C(clknet_3_3__leaf_clk),
    .D(_049_),
    .QB(_362_[5]));
 DFFL11 _719_ (.Q(duty1[6]),
    .C(clknet_3_3__leaf_clk),
    .D(_050_),
    .QB(_362_[6]));
 DFFL11 _720_ (.Q(duty1[7]),
    .C(clknet_3_3__leaf_clk),
    .D(_051_),
    .QB(_362_[7]));
 DFFL11 _721_ (.Q(duty2[0]),
    .C(clknet_3_5__leaf_clk),
    .D(_052_),
    .QB(_363_[0]));
 DFFL11 _722_ (.Q(duty2[1]),
    .C(clknet_3_7__leaf_clk),
    .D(_053_),
    .QB(_363_[1]));
 DFFL11 _723_ (.Q(duty2[2]),
    .C(clknet_3_7__leaf_clk),
    .D(_054_),
    .QB(_363_[2]));
 DFFL11 _724_ (.Q(duty2[3]),
    .C(clknet_3_7__leaf_clk),
    .D(_055_),
    .QB(_363_[3]));
 DFFL11 _725_ (.Q(duty2[4]),
    .C(clknet_3_3__leaf_clk),
    .D(_056_),
    .QB(_363_[4]));
 DFFL11 _726_ (.Q(duty2[5]),
    .C(clknet_3_1__leaf_clk),
    .D(_057_),
    .QB(_363_[5]));
 DFFL11 _727_ (.Q(duty2[6]),
    .C(clknet_3_3__leaf_clk),
    .D(_058_),
    .QB(_363_[6]));
 DFFL11 _728_ (.Q(duty2[7]),
    .C(clknet_3_3__leaf_clk),
    .D(_059_),
    .QB(_363_[7]));
 DFFL11 _729_ (.Q(duty3[0]),
    .C(clknet_3_4__leaf_clk),
    .D(_060_),
    .QB(_364_[0]));
 DFFL11 _730_ (.Q(duty3[1]),
    .C(clknet_3_6__leaf_clk),
    .D(_061_),
    .QB(_364_[1]));
 DFFL11 _731_ (.Q(duty3[2]),
    .C(clknet_3_4__leaf_clk),
    .D(_062_),
    .QB(_364_[2]));
 DFFL11 _732_ (.Q(duty3[3]),
    .C(clknet_3_6__leaf_clk),
    .D(_063_),
    .QB(_364_[3]));
 DFFL11 _733_ (.Q(duty3[4]),
    .C(clknet_3_3__leaf_clk),
    .D(_064_),
    .QB(_364_[4]));
 DFFL11 _734_ (.Q(duty3[5]),
    .C(clknet_3_2__leaf_clk),
    .D(_065_),
    .QB(_364_[5]));
 DFFL11 _735_ (.Q(duty3[6]),
    .C(clknet_3_2__leaf_clk),
    .D(_066_),
    .QB(_364_[6]));
 DFFL11 _736_ (.Q(duty3[7]),
    .C(clknet_3_2__leaf_clk),
    .D(_067_),
    .QB(_364_[7]));
 DFFL11 _737_ (.Q(rx_shift[0]),
    .C(clknet_3_1__leaf_clk),
    .D(_068_),
    .QB(_340_));
 DFFL11 _738_ (.Q(rx_shift[1]),
    .C(clknet_3_5__leaf_clk),
    .D(_069_),
    .QB(_339_));
 DFFL11 _739_ (.Q(rx_shift[2]),
    .C(clknet_3_5__leaf_clk),
    .D(_070_),
    .QB(_338_));
 DFFL11 _740_ (.Q(rx_shift[3]),
    .C(clknet_3_5__leaf_clk),
    .D(_071_),
    .QB(_337_));
 DFFL11 _741_ (.Q(rx_shift[4]),
    .C(clknet_3_4__leaf_clk),
    .D(_072_),
    .QB(_336_));
 DFFL11 _742_ (.Q(rx_shift[5]),
    .C(clknet_3_1__leaf_clk),
    .D(_073_),
    .QB(_335_));
 DFFL11 _743_ (.Q(rx_shift[6]),
    .C(clknet_3_0__leaf_clk),
    .D(_074_),
    .QB(_334_));
 DFFL11 _744_ (.Q(rx_shift[7]),
    .C(clknet_3_0__leaf_clk),
    .D(_075_),
    .QB(_333_));
 DFFL11 _745_ (.Q(tx_shift[0]),
    .C(clknet_3_5__leaf_clk),
    .D(_076_),
    .QB(_332_));
 DFFL11 _746_ (.Q(tx_shift[1]),
    .C(clknet_3_5__leaf_clk),
    .D(_077_),
    .QB(_331_));
 DFFL11 _747_ (.Q(tx_shift[2]),
    .C(clknet_3_4__leaf_clk),
    .D(_078_),
    .QB(_330_));
 DFFL11 _748_ (.Q(tx_shift[3]),
    .C(clknet_3_4__leaf_clk),
    .D(_079_),
    .QB(_329_));
 DFFL11 _749_ (.Q(tx_shift[4]),
    .C(clknet_3_1__leaf_clk),
    .D(_080_),
    .QB(_328_));
 DFFL11 _750_ (.Q(tx_shift[5]),
    .C(clknet_3_1__leaf_clk),
    .D(_081_),
    .QB(_327_));
 DFFL11 _751_ (.Q(tx_shift[6]),
    .C(clknet_3_1__leaf_clk),
    .D(_082_),
    .QB(_326_));
 DFFL11 _752_ (.Q(bit_cnt[0]),
    .C(clknet_3_5__leaf_clk),
    .D(_083_),
    .QB(_359_[0]));
 DFFL11 _753_ (.Q(bit_cnt[1]),
    .C(clknet_3_5__leaf_clk),
    .D(_084_),
    .QB(_004_));
 DFFL11 _754_ (.Q(bit_cnt[2]),
    .C(clknet_3_5__leaf_clk),
    .D(_085_),
    .QB(_003_));
 DFFL11 _755_ (.Q(bit_cnt[3]),
    .C(clknet_3_5__leaf_clk),
    .D(_086_),
    .QB(_002_));
 DFFL11 _756_ (.Q(ss_latched[0]),
    .C(clknet_3_4__leaf_clk),
    .D(_087_),
    .QB(_001_));
 DFFL11 _757_ (.Q(ss_latched[1]),
    .C(clknet_3_4__leaf_clk),
    .D(_088_),
    .QB(_000_));
 INVR00 clkbuf_0_clk (.OUT1(clknet_0_clk),
    .IN1(clk));
 INVR00 clkbuf_3_0__f_clk (.OUT1(clknet_3_0__leaf_clk),
    .IN1(clknet_0_clk));
 INVR00 clkbuf_3_1__f_clk (.OUT1(clknet_3_1__leaf_clk),
    .IN1(clknet_0_clk));
 INVR00 clkbuf_3_2__f_clk (.OUT1(clknet_3_2__leaf_clk),
    .IN1(clknet_0_clk));
 INVR00 clkbuf_3_3__f_clk (.OUT1(clknet_3_3__leaf_clk),
    .IN1(clknet_0_clk));
 INVR00 clkbuf_3_4__f_clk (.OUT1(clknet_3_4__leaf_clk),
    .IN1(clknet_0_clk));
 INVR00 clkbuf_3_5__f_clk (.OUT1(clknet_3_5__leaf_clk),
    .IN1(clknet_0_clk));
 INVR00 clkbuf_3_6__f_clk (.OUT1(clknet_3_6__leaf_clk),
    .IN1(clknet_0_clk));
 INVR00 clkbuf_3_7__f_clk (.OUT1(clknet_3_7__leaf_clk),
    .IN1(clknet_0_clk));
endmodule
