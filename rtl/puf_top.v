module puf_top(input clk,input reset,input start,output [9:0] fingerprint,output done);
 wire launch,response;
 wire [9:0] challenge;
 arbiter_puf #(.N(10)) core(launch,challenge,reset,response);
 puf_fingerprint controller(clk,reset,start,response,launch,challenge,fingerprint,done);
endmodule
