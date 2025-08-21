`include "uvm_macros.svh"
import uvm_pkg::*;

class ALU_Random_Test extends uvm_test;
    ALU_Environment alu_environment;
    alu_random_sequence alu_sequence;
    `uvm_component_utils(ALU_Random_Test)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        alu_environment = ALU_Environment::type_id::create("environment", this);
    endfunction

    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
        alu_sequence = alu_random_sequence::type_id::create("alu_sequence");
        alu_sequence.start(alu_environment.agent.sequencer);
        phase.drop_objection(this);
        `uvm_info(get_type_name(), "End of testcase", UVM_LOW);
    endtask

endclass