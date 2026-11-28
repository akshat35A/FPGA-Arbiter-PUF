// Educational structural model. Physical placement and routing determine actual PUF behavior.
module arbiter_puf #(parameter N=10)(
 input launch, input [N-1:0] challenge, input reset,
 output reg response
);
 wire [N:0] top_path, bottom_path;
 assign top_path[0]=launch;
 assign bottom_path[0]=launch;
 genvar i;
 generate for(i=0;i<N;i=i+1) begin: stage
  (* keep = "true" *) wire t,b;
  assign t=challenge[i]?bottom_path[i]:top_path[i];
  assign b=challenge[i]?top_path[i]:bottom_path[i];
  assign top_path[i+1]=t;
  assign bottom_path[i+1]=b;
 end endgenerate
 always @(posedge bottom_path[N] or posedge reset)
  if(reset) response<=0;
  else response<=top_path[N];
endmodule
