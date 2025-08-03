`timescale 1ns / 1ps

module prom_mun_0(
    input wire [2:0] addr_num,
    input wire [3:0] number,
    input wire [5:0] state,
    output reg [0:5] M_num
      
    );
    reg [3:0] akt_num;
    reg [5:0] akt_sta;
    reg [0:7] rom_0 [0:5];
    reg [0:7] rom_1 [0:5];
    reg [0:7] rom_2 [0:5];
    reg [0:7] rom_3 [0:5];
    reg [0:7] rom_4 [0:5];
    reg [0:7] rom_5 [0:5];
    reg [0:7] rom_6 [0:5];
    reg [0:7] rom_7 [0:5];
    

    
    parameter data_0 = {
        6'b100001,
        6'b000000,
        6'b001100,
        6'b001100,
        6'b001100,
        6'b001100,
        6'b000000,
        6'b100001
    };
        parameter data_1 = {
        6'b110011,
        6'b100011,
        6'b000011,
        6'b110011,
        6'b110011,
        6'b110011,
        6'b110011,
        6'b100001
    };
        parameter data_2 = {
        6'b100001,
        6'b000000,
        6'b001100,
        6'b111100,
        6'b111001,
        6'b110011,
        6'b100110,
        6'b000000
    };
        parameter data_3 = {
        6'b100001,
        6'b000000,
        6'b001100,
        6'b110001,
        6'b110001,
        6'b001100,
        6'b000000,
        6'b100001
    };
        parameter data_4 = {
        6'b111001,
        6'b110001,
        6'b110001,
        6'b100001,
        6'b000000,
        6'b111001,
        6'b111001,
        6'b111001
    };
        parameter data_5 = {
        6'b000000,
        6'b000000,
        6'b001111,
        6'b001111,
        6'b000001,
        6'b111100,
        6'b001100,
        6'b100001
    };
        parameter data_6 = {
        6'b100001,
        6'b000000,
        6'b001100,
        6'b001100,
        6'b000001,
        6'b001100,
        6'b001100,
        6'b100001
    };
        parameter data_7 = {
        6'b000000,
        6'b000000,
        6'b111001,
        6'b110011,
        6'b110011,
        6'b100111,
        6'b100111,
        6'b001111
    };
    
        always@(*)
            begin
               akt_num = number; 
            end
            
        always@(*)
            begin
               akt_sta = state; 
            end
    
        always@(*)
            begin
                if (state == 6'b001100 || state == 6'b100001)
                    begin
                        case(akt_num)
                            0: M_num = rom_5[addr_num];
                            1: M_num = rom_5[addr_num];
                            2: M_num = rom_5[addr_num];
                            3: M_num = rom_4[addr_num];
                            4: M_num = rom_4[addr_num];
                            5: M_num = rom_4[addr_num];
                            6: M_num = rom_3[addr_num];
                            7: M_num = rom_3[addr_num];
                            8: M_num = rom_3[addr_num];
                            9: M_num = rom_2[addr_num];
                            10: M_num = rom_2[addr_num];
                            11: M_num = rom_2[addr_num];
                            12: M_num = rom_1[addr_num];
                            13: M_num = rom_1[addr_num];
                            14: M_num = rom_1[addr_num];
                            15: M_num = rom_0[addr_num];
                            default: M_num = rom_0[addr_num];
                        endcase
                    end
                else
                    begin
                        case(akt_num)
                            0: M_num = rom_1[addr_num];
                            1: M_num = rom_1[addr_num];
                            2: M_num = rom_1[addr_num];
                            3: M_num = rom_0[addr_num];
                            default: M_num = rom_0[addr_num];
                        endcase
                    end
                

            end
    
    
    integer i;
    
    initial
        begin
            for (i=0; i<8; i=i+1)
            begin
                rom_0[i] = data_0[(47-(6*i)) -: 6];
                rom_1[i] = data_1[(47-(6*i)) -: 6];
                rom_2[i] = data_2[(47-(6*i)) -: 6];
                rom_3[i] = data_3[(47-(6*i)) -: 6];
                rom_4[i] = data_4[(47-(6*i)) -: 6];
                rom_5[i] = data_5[(47-(6*i)) -: 6];
                rom_6[i] = data_6[(47-(6*i)) -: 6];
                rom_7[i] = data_7[(47-(6*i)) -: 6];
                                
            end
        end
 

//    assign M_num = rom_0[addr_num];
endmodule
