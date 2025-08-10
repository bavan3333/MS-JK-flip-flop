`timescale 1ns / 1ps

module mslt1_tb;
    reg clk;
    reg rst;
    reg j1, k1;
    wire q1, q1bar;
    wire q2, q2bar;

    top_ms1 uut (
        .clk(clk),
        .rst(rst),
        .j1(j1),
        .k1(k1),
        .q1(q1),
        .q1bar(q1bar),
        .q2(q2),
        .q2bar(q2bar)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 1; j1 = 0; k1 = 0;
        #10 rst = 0;

        j1 = 1; k1 = 0; #20;
        j1 = 0; k1 = 1; #20;
        j1 = 1; k1 = 1; #20;
        j1 = 0; k1 = 0; #20;

        j1 = 1; k1 = 0; #20;
        j1 = 0; k1 = 1; #20;
        j1 = 1; k1 = 1; #20;
        j1 = 0; k1 = 0; #20;

        $finish;
    end
endmodule
