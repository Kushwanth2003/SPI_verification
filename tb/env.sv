class env extends uvm_env;
	`uvm_component_utils(env)
	virtual apb_inff in0;
	virtual spi_inff in1;
	
	apb_agent_top apb_top;
	spi_agent_top spi_top;
	scoreboard sb;
	env_config env_cfg;

function new(string name="env",uvm_component parent);
	super.new(name,parent);	
endfunction:new

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfg))
	`uvm_fatal("ENV","cannot get() the env_config are you set properly?")
	if(env_cfg.has_apb_agt)
		begin
			apb_top=apb_agent_top::type_id::create("apb_top",this);
		end
	
	if(env_cfg.has_spi_agt)
		begin
			spi_top=spi_agent_top::type_id::create("spi_top",this);
		end
	if(env_cfg.has_scoreboard)
		begin
			sb=scoreboard::type_id::create("sb",this);
		end
endfunction:build_phase

function void connect_phase(uvm_phase phase);
	apb_top.apb_agt[0].apb_monh.apb_mon_port.connect(sb.fifo_apb[0].analysis_export);
	spi_top.spi_agt[0].spi_monh.spi_mon_port.connect(sb.fifo_spi[0].analysis_export);

endfunction

endclass:env
