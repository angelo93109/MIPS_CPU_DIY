`include "defines.v"

module inst_rom(
	input wire                    ce,
	input wire[`InstAddrBus]			addr,
	output reg[`InstBus]					inst
);

    reg[`InstBus]  inst_mem [0:`InstMemNum-1];

    initial $readmemh ("/remote/us01home50/yenchieh/CPU_DIY/Angelo_CPU/rtl/inst_rom.data", inst_mem);

    always @(*) begin
        if(ce == `ChipDisable) begin
            inst <= `ZeroWord;
        end else begin
            // pc + 4 each time, if we want to let inst_mem[0], inst_mem[1], inst_mem[2], need to divide by four
            inst <= inst_mem[addr[`InstMemNumLog2 +1:2]];
        end
    end

endmodule