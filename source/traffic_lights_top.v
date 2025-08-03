`timescale 1ns / 1ps

module traffic_lights_top
    (
    input wire CLK100MHZ,BTNC, 
    input wire [12:0] SW, 
    output wire [5:0] LED, 
    output wire [6:0] a_to_g, 
    output wire [7:0] AN, 
    output wire DP,
    output wire VGA_HS, VGA_VS,
    output wire [3:0] VGA_R, VGA_G,
    output wire [3:0] VGA_B
    );
    
    wire clk3clk25, clr, vidon; 
    wire [9:0] hc, vc;
    wire [11:0] picturepix;
    wire [18:0] rom_addr19;
    wire [2:0] add_num4;
    wire [0:5] m_num;
    //wire [3:0] number;  
    wire [3:0] counter;
    wire [5:0] stater;
    
    
    clkdiv U1 (.clk(CLK100MHZ), .clr(BTNC), .clk3(clk3), .clk25(clk25));
    traffic U2 (.clk(clk3), .clr(BTNC), .sw(SW), .lights(LED), .counter(counter), .stater(stater) );
    hex7seg U3 (.count(counter), .a_to_g(a_to_g), .an(AN), .dp(DP));
    
    vga_640x480 U4 (.clk(clk25), .clr(BTNC), .hsync(VGA_HS), .vsync(VGA_VS), .hc(hc), .vc(vc), .vidon(vidon));
    vga_pictures U5 (.vidon(vidon), .hc(hc), .vc(vc), .red(VGA_R), .green(VGA_G), .blue(VGA_B), .M(picturepix), .light_stat(stater), .sw(SW), .rom_addr19(rom_addr19), .m_num(m_num), .add_num4(add_num4));
    traffic_lights_graph U7 (.addra(rom_addr19), .clka(clk25), .douta(picturepix));
    prom_mun_0 U8 (.addr_num(add_num4), .M_num(m_num), .number(counter), .state(stater));
    
    
    
endmodule