module control_unit (
input [6:0] opcode,
output reg RegWrite,
output reg ALUSrc,
output reg MemRead,
output reg MemWrite,
output reg MemtoReg,
output reg Branch,
output reg [1:0] ALUOp);

always @(*) begin
RegWrite = 0;
ALUSrc = 0;
MemRead = 0;
MemWrite = 0;
MemtoReg = 0;
Branch = 0;
ALUOp = 2'b00;

case(opcode)

7'b0110011: begin
RegWrite = 1;
ALUSrc = 0;
MemRead = 0;
MemWrite = 0;
MemtoReg = 0;
Branch = 0;
ALUOp = 2'b10;
end

7'b0010011: begin
RegWrite = 1;
ALUSrc = 1;
MemRead = 0;
MemWrite = 0;
MemtoReg = 0;
Branch = 0;
ALUOp = 2'b11;
end

7'b0000011: begin
RegWrite = 1;
ALUSrc = 1;
MemRead = 1;
MemWrite = 0;
MemtoReg = 1;
Branch = 0;
ALUOp = 2'b00;
end

7'b100011: begin
RegWrite = 0;
ALUSrc = 0;
MemRead = 0;
MemWrite = 0;
MemtoReg = 0;
Branch = 1;
ALUOp =2'b01;
end

7'b0110111: begin
RegWrite = 0;
ALUSrc = 0;
MemRead = 0;
MemWrite = 0;
MemtoReg = 0;
Branch = 1;
ALUOp = 2'b01;
end

7'b0110111: begin
RegWrite = 1;
ALUSrc = 1;
MemRead = 0;
MemtoReg = 0;
Branch = 0;
ALUOp = 2'bxx;
end

default: begin

end

endcase
end

endmodule














