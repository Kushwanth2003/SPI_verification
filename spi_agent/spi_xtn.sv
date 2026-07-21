class spi_xtn extends uvm_sequence_item;
	`uvm_object_utils(spi_xtn)
	bit sclk_o;
	bit ss_o;
	bit [7:0]mosi_o;
	rand bit[7:0]miso_i;

function new(string name="spi_xtn");
	super.new(name);
endfunction:new
function void do_print(uvm_printer printer);
	printer.print_field("sclk_o",this.sclk_o,1,UVM_BIN);
	printer.print_field("ss_o",this.ss_o,1,UVM_BIN);
	printer.print_field("mosi_o",this.mosi_o,8,UVM_BIN);
	printer.print_field("miso_i",this.miso_i,8,UVM_BIN);
endfunction:do_print
endclass:spi_xtn