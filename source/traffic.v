`timescale 1ns / 1ps


module traffic(input wire clk, clr, input wire[1:0] sw, output reg [5:0] lights, output wire [3:0] counter, output reg [5:0] stater);
    reg[5:0] state;
    reg[3:0] count;
    
    parameter S0 = 4'b0001, S1 = 4'b0010, S2 = 4'b0011, S3 = 4'b0100, S4 = 4'b0101, S5 = 4'b0110, S6 = 4'b0111, S7 = 4'b1000, S8 = 4'b1001, S9 = 4'b1010;
    
    parameter SEC5 = 4'b1111, SEC1 = 4'b0011;
   
    assign counter = count;

    
    always @(posedge clk or posedge clr) begin
    if(clr==1) 
        begin
            state<=S0;
            count<=0;
        end
    else 
        if (sw[0]== 1)
            begin
        
                  if (state[3] == 1)
                state<=S0;  
        
        
        case(state)
            S0: if(count<SEC5)
                    begin
                        state<=S0;
                        count<=count+1;
                    end
                else 
                    begin
                        state<=S1;
                        count<=0;
                    end
            S1: if(count<SEC1) 
                    begin
                        state <= S1;
                        count<=count+1;
                    end
                else 
                    begin
                        state<=S2;
                        count<=0;
                    end
            S2: if(count<SEC1)
                    begin
                        state<=S2;
                        count<=count+1;
                    end
                else 
                    begin
                        state<=S3;
                        count<=0;
                    end
            S3: if(count<SEC1)
                    begin
                        state <= S3;
                        count<=count+1;
                    end
                else 
                begin
                    state<=S4;
                    count<=0;
                end
            S4: if(count<SEC5)begin
                    state<=S4;
                    count<=count+1;
                end
                else begin
                    state<=S5;
                    count<=0;
                end
            S5: if(count<SEC1) begin
                    state <= S5;
                    count<=count+1;
                end
                else begin
                    state<=S6;
                    count<=0;
                end
           S6: if(count<SEC1)begin
                    state<=S6;
                    count<=count+1;
                end
                else begin
                    state<=S7;
                    count<=0;
                end
            S7: if(count<SEC1) begin
                    state <= S7;
                    count<=count+1;
                end
                else begin
                    state<=S0;
                    count<=0;
                end
            default state<=S0;
        endcase       
    end
        
        else
            begin
                if (state[3] == 0)
                    state<=S8;
                
                case(state)
    
                S8: if(count<SEC1)
                        begin
                            state<=S8;
                            count<=count+1;
                        end
                    else 
                        begin
                            state<=S9;
                            count<=0;
                        end
                S9: if(count<SEC1) 
                        begin
                            state <= S9;
                            count<=count+1;
                        end
                    else 
                        begin
                            state<=S8;
                            count<=0;
                        end
    
                endcase
        end        
    end
    
    always@(*) 
    begin
        case(state)
            S0: begin
                    lights = 6'b001100;
                    stater = 6'b001100;
                end
            S1: begin
                    lights = 6'b010100;
                    stater = 6'b010100;
                end
            S2: begin 
                    lights = 6'b100100;
                    stater = 6'b100100;
                end
            S3: begin 
                    lights = 6'b100110;
                    stater = 6'b100110;
                end
            S4: begin 
                    lights = 6'b100001;
                    stater = 6'b100001;
                end
            S5: begin 
                    lights = 6'b100010;
                    stater = 6'b100010;
                end
            S6: begin 
                    lights = 6'b100100;
                    stater = 6'b100100;
                end
            S7: begin 
                    lights = 6'b110100;
                    stater = 6'b110100;
                end
            S8: begin 
                    lights = 6'b010010;
                    stater = 6'b010010;
                end
            S9: begin 
                    lights = 6'b000000;
                    stater = 6'b000000;
                end              
            default lights = 6'b11111;
        endcase
    end
endmodule