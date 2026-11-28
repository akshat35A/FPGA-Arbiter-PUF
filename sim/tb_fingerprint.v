 `timescale 1ns/1ps
module tb_fingerprint;
 reg clk=0,reset=1,start=0;
 wire launch,done;
 wire [9:0] challenge,fingerprint;
 wire response=challenge[0];
 always #5 clk=~clk;
 puf_fingerprint dut(clk,reset,start,response,launch,challenge,fingerprint,done);
 initial begin
  #20 reset=0; #10 start=1; #10 start=0;
  wait(done); #1;
  if(fingerprint!==10'b0101010101) $fatal(1,"unexpected fingerprint");
  $display("Controller test passed");$finish;
 end
 initial begin #2000; $fatal(1,"timeout");end
endmodule
