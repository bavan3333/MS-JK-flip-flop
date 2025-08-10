
module top_ms1( 
input wire clk,
input wire rst,
input wire j1,k1,
input wire j2,k2,
output wire q1,q1bar,
output wire q2,q2bar
);
ms_lt1 m1(.j(j1),.k(k1),.q(q1),.qbar(q1bar),.clk(clk),.rst(rst)); 
ms_lt1 s1(.j(q1),.k(q1bar),.q(q2),.qbar(q2bar),.clk(~clk),.rst(rst)); 

endmodule


module ms_lt1( 
    input j,
    input k,
    input rst,
    input clk,
    output reg q,
    output qbar
);
    assign qbar = ~q;

    always @(j or k or clk or rst) begin
        if (rst) begin
            q <= 0;
        end
        else if (clk) begin
            case ({j,k})
                2'b00: q <= q;
                2'b01: q <= 0;
                2'b10: q <= 1;
                2'b11: q <= ~q;
            endcase
        end
    end
endmodule


