`timescale 1ns / 1ps


module vga_pictures(
    input wire vidon,
    input wire [9:0] hc, vc,
    input wire [11:0] M,
    input wire [0:5] m_num,//ez
    input wire [12:0] sw,
    input wire [5:0] light_stat,
    output wire [18:0] rom_addr19,
    output wire [2:0] add_num4,//ez
    output reg [3:0] red, green, blue
    );
    
    parameter hbp = 10'b0010010000; // Vízszintes back porch = 144 (128+16)
    parameter vbp = 10'b0000011111; // Fßgg�?leges back porch = 31 (2+29)
    parameter W = 630;
    parameter H = 470;
    parameter W_num = 6;//ez
    parameter H_num = 8;//ez
    
    
    wire [10:0] C1, R1, xpix, ypix;
    wire [10:0] C_num, R_num, add_num, num_pix;// ez
    wire [18:0] rom_addr1, rom_addr2;
    reg spriteon,R,G,B;
    
    assign C1 = 11'b00000001000;
    assign R1 = 11'b00000001010;
    assign C_num = 11'b00101000110;//325
    assign R_num = 11'b00110101000;//421
    assign add_num = vc-vbp-R_num;
    assign num_pix = hc-hbp-C_num;
    assign add_num4 = add_num[2:0];
    
    assign ypix = vc-vbp-R1;
    assign xpix = hc-hbp-C1;
    
    // rom_addr1 = y*(128+64+32+16) = y*240

    assign rom_addr1 = {ypix,9'b000000000} +  {3'b000,ypix,6'b000000} +  {4'b0000,ypix,5'b00000} +  {6'b000000,ypix,3'b000} +  {7'b0000000,ypix,2'b00};            
    // rom_addr2 = y*240 + x
    assign rom_addr2 = rom_addr1 + {8'b00000000,xpix};
    assign rom_addr19 = rom_addr2[18:0];
   
// Sprite video kimenet engedÊlyezÊse sprite rÊgión belßl
    always@(*)
        begin
            if ((hc >= C1+hbp) && (hc < C1+hbp+W) && (vc >= R1+vbp) && (vc < R1+vbp+H))
                spriteon = 1;
            else
                spriteon = 0;
         end
        
// Video színjelek kiadåsa
    always@(*)
        begin
            red = 0;
            green = 0;
            blue = 0;
            if (vidon == 1)
                begin
                    if ((hc >= hbp) && (hc < hbp+10) || (hc >= hbp+630) && (hc < hbp+640) || (vc >= vbp) && (vc < vbp+10) || (vc >= vbp+470) && (vc < vbp+480))
                        begin
                            red = sw[12:9];
                            green = sw[8:5];
                            blue = sw[4:1];
                        end
                    else if  ((spriteon == 1) && (vidon == 1))
                        begin
                                                 
                            if ((hc >= hbp+200) && (hc < hbp+277) && (vc >= vbp+132) && (vc < vbp+210) && (light_stat[5]))
                                begin
                                    if (M[11:8] == 4'b0000 && M[7:4] == 4'b0000 && M[3:0] == 4'b0000)
                                        begin 
                                            red = 4'b1111;
                                            green = M[7:4];
                                            blue = M[3:0];                                       
                                        end
                                    else
                                        begin
                                            red = M[11:8];
                                            green = M[7:4];
                                            blue = M[3:0];
                                        end 
                                  end
                             else if ((hc >= hbp+370) && (hc < hbp+447) && (vc >= vbp+132) && (vc < vbp+210) && (light_stat[2]))
                                begin
                                    if (M[11:8] == 4'b0000 && M[7:4] == 4'b0000 && M[3:0] == 4'b0000)
                                        begin 
                                            red = 4'b1111;
                                            green = M[7:4];
                                            blue = M[3:0];                                       
                                        end
                                    else
                                        begin
                                            red = M[11:8];
                                            green = M[7:4];
                                            blue = M[3:0];
                                        end 
                                  end
                            else if ((hc >= hbp+200) && (hc < hbp+277) && (vc >= vbp+212) && (vc < vbp+291) && (light_stat[4]))
                                begin
                                    if (M[11:8] == 4'b0000 && M[7:4] == 4'b0000 && M[3:0] == 4'b0000)
                                        begin 
                                            red = 4'b1111;
                                            green = 4'b1111;
                                            blue = M[3:0];                                       
                                        end
                                    else
                                        begin
                                            red = M[11:8];
                                            green = M[7:4];
                                            blue = M[3:0];
                                        end 
                                  end
                             else if ((hc >= hbp+370) && (hc < hbp+447) && (vc >= vbp+212) && (vc < vbp+291) && (light_stat[1]))
                                begin
                                    if (M[11:8] == 4'b0000 && M[7:4] == 4'b0000 && M[3:0] == 4'b0000)
                                        begin 
                                            red = 4'b1111;
                                            green = 4'b1111;
                                            blue = M[3:0];                                       
                                        end
                                    else
                                        begin
                                            red = M[11:8];
                                            green = M[7:4];
                                            blue = M[3:0];
                                        end 
                                  end
                             else if ((hc >= hbp+200) && (hc < hbp+277) && (vc >= vbp+294) && (vc < vbp+371) && (light_stat[3]))
                                begin
                                    if (M[11:8] == 4'b0000 && M[7:4] == 4'b0000 && M[3:0] == 4'b0000)
                                        begin 
                                            red = M[11:8];
                                            green = 4'b1111;
                                            blue = M[3:0];                                       
                                        end
                                    else
                                        begin
                                            red = M[11:8];
                                            green = M[7:4];
                                            blue = M[3:0];
                                        end                                     
                                  end
                             else if ((hc >= hbp+370) && (hc < hbp+447) && (vc >= vbp+294) && (vc < vbp+371) && (light_stat[0]))
                                begin
                                    if (M[11:8] == 4'b0000 && M[7:4] == 4'b0000 && M[3:0] == 4'b0000)
                                        begin 
                                            red = M[11:8];
                                            green = 4'b1111;
                                            blue = M[3:0];                                       
                                        end
                                    else
                                        begin
                                            red = M[11:8];
                                            green = M[7:4];
                                            blue = M[3:0];
                                        end   
                                  end
                            else if ((hc >= C_num+hbp) && (hc < C_num+hbp+W_num) && (vc >= R_num+vbp) && (vc < R_num+vbp+H_num))
                                begin
                                    if (m_num[num_pix] == 1)
                                        begin
                                            red = M[11:8];
                                            green = M[7:4];
                                            blue = M[3:0];  
                                        end
//                                    R = m_num[num_pix];
//                                    G = m_num[num_pix];
//                                    B = m_num[num_pix];
//                                    red = {R,R,R,R};
//                                    green = {G,G,G,G};
//                                    blue = {B,B,B,B};
                                    else
                                        begin
                                            red = {0,0,0,0};
                                            green = {0,0,0,0};
                                            blue = {0,0,0,0};
                                        end
                                        
                                end
                            
                            else 
                                begin 
                                    red = M[11:8];
                                    green = M[7:4];
                                    blue = M[3:0];                           
                                end                        
                        end
                        
                        
                end
        end
endmodule