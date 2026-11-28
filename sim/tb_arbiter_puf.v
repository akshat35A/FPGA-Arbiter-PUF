`timescale 1ns/1ps
module tb_arbiter_puf;
 reg launch=0,reset=0;
 reg [9:0] challenge=0;
 wire response;
 arbiter_puf dut(launch,challenge,reset,response);
 integer i;
 initial begin
  #1 reset=1; #5 reset=0;
  for(i=0;i<16;i=i+1) begin
   launch=0; challenge=i; #10;
   launch=1; #10;
   $display("challenge=%h response=%b",challenge,response);
  end
  $finish;
 end
endmodule
