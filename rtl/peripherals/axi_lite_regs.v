// dummy peripheral = axi slave to test the slave logic and interconnect

`timescale 1ns/1ps

// all inputs = master --> slave 
// all outputs = slave --> master 

module axi_lite_regs (
    input wire aclk, input wire aresetn, 
    
    // write address = AW 
    input wire [31:0] awaddr, 
    input wire awvalid, 
    output wire awready, 
    
    // write data = W 
    input wire [31:0] wdata, 
    input wire [3:0] wstrb,
    input wire wvalid, 
    output wire wready, 
    
    // write response = B 
    output wire [1:0] bresp, 
    output wire bvalid, 
    input wire bready, 
    
    // read address = AR
    input wire [31:0] araddr, 
    input wire arvalid, 
    output wire arready, 
    
    // read data = R
    input wire [31:0] rdata, 
    input wire [1:0] rresp, 
    input wire rvalid, 
    output wire rready
);

    // 4 32-bit registers 
    // Address 0x0 maps to regs[0], 0x4 maps to regs[1], 0x8 maps to regs[2], and 0xC maps to regs[3]
    // basically, [0:3] follows memory mapping (hence is used rather than [3:0])
    reg [31:0] regs [0:3]; 
    
    // write channel capture registers 
    reg aw_captured;            // write address captured 
    reg [31:0] awaddr_latched;  // latched address 
    reg w_captured;             // write data 
    reg [31:0] wdata_latched;   // latched data 
    
    // one cycle latency; 






endmodule 