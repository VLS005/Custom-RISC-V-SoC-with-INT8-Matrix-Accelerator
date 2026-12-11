# 1. which simulator to use 
SIM ?= verilator

# 2. what language is being used 
TOPLEVEL_LANG ?= verilog 

# 3. list all verilog sources: terminal commands to go to the file from present working directory 
VERILOG_SOURCES += $(PWD)/../rtl/picorv32.v 
VERILOG_SOURCES += $(PWD)/../rtl/bram.v
VERILOG_SOURCES += $(PWD)/../rtl/top_soc.v

# 4. set top level module 
TOPLEVEL = soc_top 

# 5. module set (name of python file containing test script)
MODULE = test_soc_top 

# 6. Enable waveform tracing in Verilator
EXTRA_ARGS += --trace --trace-fst --trace-structs

include $(shell cocotb-config --makefiles)/Makefile.sim