`timescale 1ns / 1ps
// Example 35
// VGA - Cs?∫kok


module vga_640x480(
    input wire clk,
    input wire clr,
    output reg hsync,
    output reg vsync,
    output reg [9:0] hc,
    output reg [9:0] vc,
    output reg vidon
    );
    
// Pixelek ?’rt?’ke egy v?∫zszintes vonalban = 800
    parameter hpixels = 10'b1100100000;
    
// V?∫zszintes vonalak sz?πma a kijelz??ben = 521
    parameter hlines = 10'b1000001001;

// Back porch: kit?ùlt?? ?Ëres sorok a k?’perny?? el??tt
// Front porch: kit?ùlt?? ?Ëres sorok a k?’perny?? ut?πn    
// Horizontal back porch = 144 (128+16)
    parameter hbp = 10'b0010010000;
    
// Horizontal front porch = 784 (128+16+640)
    parameter hfp = 10'b1100010000;
    
// Vertical back porch = 31 (2+29)
    parameter vbp = 10'b0000011111;
    
// Vertical front porch = 511 (2+29+480)
    parameter vfp = 10'b0111111111;
    
// F?Ëgg??leges sz?πml?πl?? enged?’lyez?’se
    reg vsenable;
    
// V?∫zszintes szinkroniz?πl?? jel sz?πml?πl??ja
    always@(posedge clk or posedge clr)
        begin
            if (clr == 1)
                hc <= 0;
            else
                begin
                    if (hc == hpixels-1)
                        begin
                            // A sz?πml?πl?? el?’rte a pixelsz?πmot
                            hc <= 0;    // sz?πml?πl?? reset
                            vsenable <= 1;  // f?Ëgg??leges sz?πml?πl?? n?ùvel?’s?’nek enged?’lyz?’se
                        end
                    else
                        begin
                            hc <= hc+1; // V?∫zszintes sz?πml?πl?? n?ùvel?’se
                            vsenable <= 0;  // vsenable off
                        end
                end
        end
    
// hsync impulzus gener?πl?πsa
// Alacsony szint?? 0-127 intervallumon
    always@(*)
        begin
            if (hc < 128)
                hsync = 0;
            else
                hsync = 1;
        end
        
// F?Ëgg??leges szinkroniz?πl?? jel sz?πml?πl??ja
    always@(posedge clk or posedge clr)
        begin
            if (clr == 1)
                vc <= 0;
            else
                if (vsenable == 1)
                    begin
                        if (vc == hlines-1)
                            // Reset, ha el?’rt?Ëk a sorok sz?πm?πt
                            vc <= 0;
                        else
                            // F?Ëgg??leges sz?πml?πl?? n?ùvel?’se
                            vc <= vc+1;
                    end
        end
        
// vsync impulzus gener?πl?πsa
// Alacsony szint?? 0 ?’s 1 ?’rt?’k eset?’n
    always@(*)
        begin
            if (vc < 2)
                vsync = 0;
            else
                vsync = 1;
        end
        
// Video out enged?’lyez?’se porch-okon bel?Ël
    always@(*)
        begin
            if ((hc < hfp) && (hc >= hbp) && (vc < vfp) && (vc >= vbp))
                vidon = 1;
            else
                vidon = 0;
        end
        
    
endmodule