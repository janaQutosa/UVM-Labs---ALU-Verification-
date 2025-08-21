# Makefile for UVM ALU Simulation

# Compiler and flags
XRUN = xrun
XRUN_FLAGS = -sv -uvm -access +rwc -linedebug

# Source files
SRC = \
	alu_sequence_item.sv \
	alu_sequencer.sv \
	alu_interface.sv \
	alu_driver.sv \
	alu_monitor.sv \
	alu_agent.sv \
	alu_random_sequence.sv \
	alu_scoreboard.sv \
	alu_subscriber.sv \
	alu_environment.sv \
	alu_random_test.sv \
	alu.sv \
	testbench.sv

# Default target
all: compile run

# Compile the design
compile:
	$(XRUN) $(XRUN_FLAGS) $(SRC)

# Run the simulation
run:
	$(XRUN) -R

# Clean generated files
clean:
	rm -rf xcelium.d
	rm -rf waves.shm
	rm -rf xrun.history
	rm -rf xrun.log
	rm -rf xrun.key
	rm -rf .simvision
	rm -rf xmverilog.log
	rm -rf *.vcd
	rm -rf *.fsdb
	rm -rf *.trn
	rm -rf *.dsn

# Clean and remove all generated files
distclean: clean
	rm -rf *.log
	rm -rf *.history
	rm -rf *.key

# Run with debug verbosity
debug: XRUN_FLAGS += +UVM_VERBOSITY=UVM_HIGH
debug: compile run

# Run with specific test
test: XRUN_FLAGS += -test $(TEST)
test: compile run

# Run with waveform dumping
wave: XRUN_FLAGS += -input waves.tcl
wave: compile run

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Compile and run simulation (default)"
	@echo "  compile   - Compile the design only"
	@echo "  run       - Run the simulation (requires compiled design)"
	@echo "  clean     - Remove most generated files"
	@echo "  distclean - Remove all generated files"
	@echo "  debug     - Run with high UVM verbosity for debugging"
	@echo "  test      - Run specific test (use: make test TEST=test_name)"
	@echo "  wave      - Run with waveform dumping"
	@echo "  help      - Show this help message"

# Phony targets
.PHONY: all compile run clean distclean debug test wave help