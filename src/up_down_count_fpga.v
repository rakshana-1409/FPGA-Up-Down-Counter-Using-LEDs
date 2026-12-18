module up_down_count_fpga(
    input clk,
    input rst,
    input mode,
    output reg [3:0]count
    );
reg [26:0]divider;

always@(posedge clk or posedge rst)
begin
if(rst)
begin
divider<=0;
count<=0;
end
else begin 
if (divider==49999999)
begin 
divider<=0;
if (mode)
count<=count+1'b1;
else
count<=count-1'b1;
end
else
divider<=divider+1'b1;
end
end
endmodule
