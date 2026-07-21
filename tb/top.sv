`timescale 1ns / 1ps

module top;

	import test_pkg::*;

	import uvm_pkg::*;
	
	bit clk;
	always #5 clk = ~clk;

	apb_inff in0(clk);
	spi_inff in1(clk);

top_module dut(.PCLK(in0.clk),.PRESET_n(in0.PRESET_n),.PADDR_i(in0.PADDR_i),.PWRITE_i(in0.PWRITE_i),.PSEL_i(in0.PSEL_i),.PENABLE_i(in0.PENABLE_i),.PWDATA_i(in0.PWDATA_i),.miso_i(in1.miso_i),.ss_o(in1.ss_o),.sclk_o(in1.sclk_o),.PREADY_o(in0.PREADY_o),.PSLVERR_o(in0.PSLVERR_o),.PRDATA_o(in0.PRDATA_o),.spi_interrupt_request_o(in1.spi_interrupt_request_o),.mosi_o(in1.mosi_o));

	initial
		begin
			uvm_config_db#(virtual apb_inff)::set(null,"*","virtual apb_inff",in0);
			uvm_config_db#(virtual spi_inff)::set(null,"*","virtual spi_inff",in1);

			run_test();
		end
endmodule:top