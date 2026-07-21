class apb_agent extends uvm_agent;
	`uvm_component_utils(apb_agent)

	apb_sequencer apb_seqrh;
	apb_driver apb_drvh;
	apb_monitor apb_monh;

	apb_config apb_cfg;

function new(string name="apb_agent",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);
		if(!uvm_config_db#(apb_config)::get(this,"","apb_config",apb_cfg))
	`uvm_fatal("APB_AGENT","cannot get() the apb_config are you set properly?")
	
	apb_monh=apb_monitor::type_id::create("monh",this);
	if(apb_cfg.is_active)
		begin
			apb_seqrh=apb_sequencer::type_id::create("seqrh",this);
			apb_drvh=apb_driver::type_id::create("drvh",this);
		end
	super.build_phase(phase);

endfunction:build_phase

function void connect_phase(uvm_phase phase);
	if(apb_cfg.is_active)
	apb_drvh.seq_item_port.connect(apb_seqrh.seq_item_export);
	super.connect_phase(phase);

endfunction

endclass:apb_agent

