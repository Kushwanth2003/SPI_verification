class spi_agent extends uvm_agent;
	`uvm_component_utils(spi_agent)

	spi_sequencer spi_seqrh;
	spi_driver spi_drvh;
	spi_monitor spi_monh;
	spi_config spi_cfg;

function new(string name="spi_agent",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);
		if(!uvm_config_db#(spi_config)::get(this,"","spi_config",spi_cfg))
	`uvm_fatal("SPI_AGENT","cannot get() the spi_config are you set properly?")
	
	spi_monh=spi_monitor::type_id::create("monh",this);
	if(spi_cfg.is_active)
		begin
			spi_seqrh=spi_sequencer::type_id::create("seqrh",this);
			spi_drvh=spi_driver::type_id::create("drvh",this);
		end
	super.build_phase(phase);

endfunction:build_phase

function void connect_phase(uvm_phase phase);
	if(spi_cfg.is_active)
	spi_drvh.seq_item_port.connect(spi_seqrh.seq_item_export);
	super.connect_phase(phase);

endfunction

endclass:spi_agent

