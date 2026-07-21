class spi_config extends uvm_object;
	`uvm_object_utils(spi_config)
	uvm_active_passive_enum is_active=UVM_ACTIVE;
	virtual spi_inff in1;
function new(string name="spi_config");
	super.new(name);
endfunction:new

endclass:spi_config