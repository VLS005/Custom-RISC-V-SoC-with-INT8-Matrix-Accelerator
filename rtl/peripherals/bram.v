// picorv32 = 32 bits --> data width = 32 bits 

// in picorv32 --> we dont simultaneously fetch instruction + load/store data --> only need 1 port: port A rather than A and B
// hence, for this phase, the bram only contains 1 port (port A) 
// in simple bram: 1 bit weA; but to connect with picorv32 core, we need a 4-bit signal for the various write operations 
// picorv32's mem_wstrb[3:0] signal:
    // 4'b0000 = Read
    // else: store the byte(s) indicated by 1 in the wstrb signal 
    // mem_wstrb = weA 
  

module bram 
    #(parameter DATA_WIDTH = 32, parameter ADDR_WIDTH = 9)
    (input wire clk, input wire [3:0] weA, input wire en, 
     input wire [ADDR_WIDTH-1:0] addrA, 
     input wire [DATA_WIDTH-1:0] dinA, 
     output reg [DATA_WIDTH-1:0] doutA); 
    
    // a block ram with 2^ADDR_WIDTH rows and DATA_WIDTH columns 
    // 2^a = 1 << a 
    (*ram_style = "block"*) reg [DATA_WIDTH-1:0] ram [(1 << ADDR_WIDTH)-1:0]; 
    
    
    always @ (posedge clk) begin
        // if enable
        if (en) begin 
            // if write enable --> write data into memory location
            if (weA[0]) ram[addrA][7:0] <= dinA[7:0]; 
            if (weA[1]) ram[addrA][15:8] <= dinA[15:8]; 
            if (weA[2]) ram[addrA][23:16] <= dinA[23:16]; 
            if (weA[3]) ram[addrA][31:24] <= dinA[31:24];
             
            // output is then what's written to memory 
            doutA <= ram[addrA]; 
        end 
    end 
    
endmodule 

