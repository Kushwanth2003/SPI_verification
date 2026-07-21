class env_config extends uvm_object;
		`uvm_object_utils(env_config)
		virtual apb_inff in0;
		virtual spi_inff in1;

		//spi_reg_block regh;
		//spi_cr1 cr1h;

		bit has_apb_agt=1;
		bit has_spi_agt=1;
		bit has_scoreboard=1;

		int apb_no_of_duts=4;
		int spi_no_of_duts=4;

		apb_config apb_cfg[];
		spi_config spi_cfg[];
		
	function new(string name="env_config");
		super.new(name);
	endfunction:new

endclass:env_config