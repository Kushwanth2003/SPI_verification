class apb_config extends uvm_object;

	`uvm_object_utils(apb_config)
	
	uvm_active_passive_enum is_active=UVM_ACTIVE;
	virtual apb_inff in0;

function new(string name="apb_config");
	super.new(name);
endfunction:new

endclass:apb_config