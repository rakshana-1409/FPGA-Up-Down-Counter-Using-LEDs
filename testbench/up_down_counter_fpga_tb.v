`timescale 1ns / 1ps

module up_down_counter_fpga_tb;

reg clk;
reg rst;
reg mode;

wire [3:0] count;


up_down_count_fpga uut (
    .clk(clk),
    .rst(rst),
    .mode(mode),
    .count(count)
);


always #5 clk = ~clk;


task counter_step;
    input direction;
    begin
        mode = direction;
        @(negedge clk);
        uut.divider = 27'd49999999;
        @(posedge clk);
        #1;
        $display("Mode=%b, Count=%b", mode, count);
    end
endtask

initial
begin
    clk = 0;
    rst = 1;
    mode = 1;

    #20;
    rst = 0;

    counter_step(1);
    counter_step(1);
    counter_step(1);

    counter_step(0);
    counter_step(0);

    #20;
    $finish;
end

endmodule
