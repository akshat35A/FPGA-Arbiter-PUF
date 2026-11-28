module puf_fingerprint(input clk,input reset,input start,input puf_response,
 output reg launch,output reg [9:0] challenge,output reg [9:0] fingerprint,output reg done);
 reg [3:0] index;
 reg [2:0] state;
 always @(posedge clk) begin
  if(reset)begin state<=0;index<=0;launch<=0;challenge<=0;fingerprint<=0;done<=0;end
  else case(state)
   0:begin done<=0;if(start)begin index<=0;fingerprint<=0;state<=1;end end
   1:begin launch<=0;challenge<=10'h155 ^ (10'h021 * index);state<=2;end
   2:begin launch<=1;state<=3;end
   3:state<=4;
   4:begin fingerprint[index]<=puf_response;launch<=0;
      if(index==9)begin done<=1;state<=0;end
      else begin index<=index+1;state<=1;end end
   default:state<=0;
  endcase
 end
endmodule
