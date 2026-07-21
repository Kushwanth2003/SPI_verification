class spi_sequence extends uvm_sequence#(spi_xtn);
	`uvm_object_utils(spi_sequence)

function new(string name="spi_sequence");
	super.new(name);
endfunction:new

task body();
  	super.body();
							
	repeat(1)
	begin
		req=spi_xtn::type_id::create("req");
			
			start_item(req);
			assert(req.randomize());
			finish_item(req);
		end
endtask
	
endclass:spi_sequence