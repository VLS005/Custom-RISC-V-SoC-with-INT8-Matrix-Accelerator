import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge


@cocotb.test() 
async def test_bram_core_execution(dut):
    ''' Verifies that the picorv32 core fetches instructions from BRAM --> executes them --> stores result'''

    # 1. start clock with frequency = 100 MHz (period = 10ns)
    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start()) 

    # 2. pre-load bram with 3 instructions 
    ## word 0 = addr 0x00: ADDI x1, x0, 5 ==> x1 = x0 + 5 = 5
    dut.bram1.ram[0].value = 0x00500093 

    ## word 1 = addr 0x04: SW x1, 64(x0) ==> store word at x1 to byte address 64 = ram[16]
    dut.bram1.ram[1].value = 0x04102023

    ## word 2 = addr 0x08: JAL x0, 0 ==> infinite loop to halt 
    dut.bram1.ram[2].value = 0x0000006F 
    dut.bram1.ram[16].value = 0x00000000     # clear target memory location 

    ## 3. reset sequence [resetn = 0]
    dut.resetn.value = 0 
    for _ in range(5):
        await RisingEdge(dut.clk)     # wait for the rising edge of clk 
    dut.resetn.value = 1              # after 5 clk cycles, resetn is disabled 

    # 4. ensure 3 instructions to finish --> ~100 cycles 
    ## picorv32: ~5 cycles for each instruction; 3 instructions = ~15 cycles; hence 100 cycles more than sufficient
    for _ in range(100):
        await RisingEdge(dut.clk)


    # 5. automated checks 
    assert dut.trap.value == 0, "CPU hits a trap = illegal instruction or memory error!" 
    assert dut.bram1.ram[16].value == 5, (
        f"Expected ram[16] == 5, got {int(dut.bram1.ram[16].value)}"
    )
