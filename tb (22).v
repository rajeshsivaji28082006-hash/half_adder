module tb_half_adder;
reg A,B;
wire Sum,Carry;
half_adder dut(
.A(A),
.B(B),
.Sum(sum),
.Carry(Carry)
);
initial begin
    $dumpfile("logic.vcd");
    $dumpvars(0,tb_half_adder);
    $monitor("time=%0t|A+%b |B=%b Carry=%b",$time,A,B,Sum,Carry);
              A=0;B=0;
              #10 A=0;B=1;
              #10 A=1;B=0;
              #10 A=1;B=1;
              #10 
              $finish;
end
endmodule