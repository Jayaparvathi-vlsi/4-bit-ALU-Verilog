module alu_4bit_tb;
  reg [3:0] a,b;
  reg [2:0] opcode;
  
  wire[3:0] result;
  wire carry;
  wire zero;
  
  alu_4bit uut(.a(a), .b(b), .opcode(opcode), .result(result), .carry(carry), .zero(zero));
  
  initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0,alu_4bit_tb);
    $monitor("A=%b B=%b opcode=%b result=%b carry=%b zero=%b",a,b,opcode,result,carry,zero);
    a=4'b0101;
    b=4'b0011;
    
    opcode=3'b000;
    #10;
    opcode=3'b001;
    #10;
    opcode=3'b010;
    #10;
    opcode=3'b011;
    #10;
    opcode=3'b100;
    #10;
    opcode=3'b101;
    #10;
    opcode=3'b110;
    #10;
    opcode=3'b111;
    #10;
    $finish;
    end
endmodule