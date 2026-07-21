class spi_driver extends uvm_driver#(spi_xtn);
	`uvm_component_utils(spi_driver)
	virtual spi_inff in1;
	spi_config spi_cfg;
	bit[7:0]ctrl;
	bit cpha;
	bit cpol;
	bit lsbfe;

function new(string name="spi_driver",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(spi_config)::get(this,"","spi_config",spi_cfg))
	`uvm_fatal("spi_DRIVER","cannot get config are you set it properly")

endfunction:build_phase

function void connect_phase(uvm_phase phase);
	//super.connect_phase(phase);
	in1=spi_cfg.in1;
endfunction

task run_phase(uvm_phase phase);
	super.run_phase(phase);
	forever
//	phase.raise_objection(this);
		begin
			seq_item_port.get_next_item(req);	
			drive_to_dut(req);
			seq_item_port.item_done();
		end
//	phase.drop_objection(this);
endtask

task drive_to_dut(spi_xtn req);
	if(!uvm_config_db#(bit[7:0])::get(this,"","bit[7:0]",ctrl))
	`uvm_fatal("SPI_DRIVER","cannot get() the config are you set it properly?")

	cpha=ctrl[2];
	cpol=ctrl[3];
	lsbfe=ctrl[0];

	wait(!in1.spi_drv_cb.ss_o)
	begin
	if(lsbfe)
	begin
	if((!cpol)&&(!cpha))
	begin
		in1.spi_drv_cb.miso_i<=req.miso_i[0];
		for(int i=1;i<=7;i++)
		begin
			@(negedge in1.spi_drv_cb.sclk_o)
			in1.spi_drv_cb.miso_i<=req.miso_i[i];
			//`uvm_info("SPI_DRV",req.sprint(),UVM_LOW)
		end
	end
	else if((cpol)&&(!cpha))
	begin	
		in1.spi_drv_cb.miso_i<=req.miso_i[0];
		for(int i=1;i<=7;i++)
		begin
			@(posedge in1.spi_drv_cb.sclk_o)
			in1.spi_drv_cb.miso_i<=req.miso_i[i];
			//`uvm_info("SPI_DRV",req.sprint(),UVM_LOW)

		end
	end
	else if((!cpol)&&(cpha))
	begin	
		for(int i=0;i<=7;i++)
		begin
			@(posedge in1.spi_drv_cb.sclk_o)
			in1.spi_drv_cb.miso_i<=req.miso_i[i];
			//`uvm_info("SPI_DRV",req.sprint(),UVM_LOW)

		end
	end
	else if((cpol)&&(cpha))
	begin	
		for(int i=0;i<=7;i++)
		begin
			@(negedge in1.spi_drv_cb.sclk_o)
			in1.spi_drv_cb.miso_i<=req.miso_i[i];
		//	`uvm_info("SPI_DRV",req.sprint(),UVM_LOW)

		end
	end
	
	end
	else
	begin
	if((!cpol)&&(!cpha))
	begin
		in1.spi_drv_cb.miso_i<=req.miso_i[7];
		for(int i=6;i>=0;i--)
		begin
			@(negedge in1.spi_drv_cb.sclk_o)
			in1.spi_drv_cb.miso_i<=req.miso_i[i];
			//`uvm_info("SPI_DRV",req.sprint(),UVM_LOW)

		end
	end
	else if((cpol)&&(!cpha))
	begin	
		in1.spi_drv_cb.miso_i<=req.miso_i[7];
		for(int i=6;i>=0;i--)
		begin
			@(posedge in1.spi_drv_cb.sclk_o)
			in1.spi_drv_cb.miso_i<=req.miso_i[i];
		//	`uvm_info("SPI_DRV",req.sprint(),UVM_LOW)

		end
	end
	else if((!cpol)&&(cpha))
	begin	
		for(int i=7;i>=0;i--)
		begin
			@(posedge in1.spi_drv_cb.sclk_o)
			in1.spi_drv_cb.miso_i<=req.miso_i[i];
		//	`uvm_info("SPI_DRV",req.sprint(),UVM_LOW)

		end
	end
	else if((cpol)&&(cpha))
	begin	
		for(int i=7;i>=0;i--)
		begin
			@(negedge in1.spi_drv_cb.sclk_o)
			in1.spi_drv_cb.miso_i<=req.miso_i[i];
			//`uvm_info("SPI_DRV",req.sprint(),UVM_LOW)

		end
	end
	
	end
end
`uvm_info(get_type_name(),$sformatf("printing from spi driver %s", req.sprint()),UVM_LOW)

endtask

endclass:spi_driver
