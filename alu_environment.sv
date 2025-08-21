`include "uvm_macros.svh"
import uvm_pkg::*;

class ALU_Environment extends uvm_env;
    ALU_Agent agent;
    ALU_Scoreboard scoreboard;
    ALU_Subscriber subscriber;
    `uvm_component_utils(ALU_Environment)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = ALU_Agent::type_id::create("agent", this);
        scoreboard = ALU_Scoreboard::type_id::create("scoreboard", this);
        subscriber = ALU_Subscriber::type_id::create("subscriber", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agent.monitor.port.connect(scoreboard.exp);
        agent.monitor.port.connect(subscriber.analysis_export);
    endfunction

endclass