// A memory transfer completes if and only if mem_valid == 1 AND mem_ready == 1 on the same rising edge of clk. 
// While mem_valid is high and mem_ready is low, PicoRV32 holds mem_addr, mem_wdata, and mem_wstrb completely stable until your memory slave finishes.

module soc_top(
    input wire clk, input wire resetn, output wire trap
); 

    // mem_valid: driven by picorv32 core -- valid mem_addr and mem_wstrb on the bus 
    // mem_ready: driven by BRAM -- request has been completed (for write: data has been latched) 
    reg mem_ready;                                  // driven by always blk --> must be a reg 
    wire mem_valid, mem_instr;                      // outputs of picorv32 core --> must be wires 
    wire [3:0] mem_wstrb;                           // determine read/write to what byte within word 
    wire [31:0] mem_addr, mem_wdata, mem_rdata;     // data to be read/written 
    
    // for memory transfer: mem_valid == 1 && mem_readu == 1 on the same rising clk edge 
    // if mem_valid == 1 && mem_ready == 0 --> mem_addr, mem_wstrb, mem_wdata held constant 
    
    // since bram has the 1 cycle latency: data is latched only the next cycle after the address is latched 
    wire bram_en = mem_valid && !mem_ready;        // enable bram access the cycle before 
    
    always @ (posedge clk) begin 
        if (!resetn) mem_ready <= 1'b0;             // reset mem_ready signal 
        else mem_ready <= mem_valid && !mem_ready;  // if in the previous clk cycle, mem_ready = 0 --> in current cycle: mem_ready = 1 (one cycle latency) 
    end 
    
    picorv32 core (.clk(clk), .resetn(resetn), .trap(trap), .mem_valid(mem_valid), .mem_instr(mem_instr), .mem_ready(mem_ready), .mem_wstrb(mem_wstrb), .mem_addr(mem_addr), .mem_wdata(mem_wdata), .mem_rdata(mem_rdata)); 
    bram bram1 (.clk(clk), .weA(mem_wstrb), .en(bram_en), .addrA(mem_addr[10:2]), .dinA(mem_wdata), .doutA(mem_rdata));  
    // bram is word-addressed, picorv32 is byte addressed 
    // mem_addr[ADDR_WIDTH-1:2] = which row to be chosen (which word to be chosen)
    // mem_addr[1:0] = which of the 4 bytes within the word is to be chosen
    

endmodule 