`include "uvm_macros.svh"
import uvm_pkg::*;

class alu_random_sequence extends uvm_sequence #(alu_sequence_item);
    `uvm_object_utils(alu_random_sequence)

    function new(string name = "alu_random_sequence");
        super.new(name);
    endfunction

    task body();
        alu_sequence_item req = alu_sequence_item::type_id::create("req");
        
        // Reset the DUT
        req.rst = 1;
        start_item(req);
        `uvm_info(get_type_name(), "Reset the DUT", UVM_NONE);
        finish_item(req);
        #10;

        // Send randomized transactions
        repeat(500) begin
            req = alu_sequence_item::type_id::create("req");
            start_item(req);
            assert(req.randomize() with {rst == 0;});
            finish_item(req);
            #10;
        end
    endtask

endclass