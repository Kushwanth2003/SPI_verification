class spi_agent_top extends uvm_env;
	`uvm_component_utils(spi_agent_top)
	spi_agent spi_agt[];
	env_config env_cfg;
	
function new(string name="spi_agent_top",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);
	if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfg))
	`uvm_fatal("SPI_AGENT_TOP","cannot get() the env_config are you set proprely?")
	if(env_cfg.has_spi_agt)
	begin
	spi_agt=new[env_cfg.spi_no_of_duts];
	foreach(spi_agt[i])
	begin
		spi_agt[i]=spi_agent::type_id::create($sformatf("spi_agt[%0d]",i),this);

		uvm_config_db#(spi_config)::set(this,$sformatf("spi_agt[%0d]*",i),"spi_config",env_cfg.spi_cfg[i]);
	end
end
	super.build_phase(phase);

endfunction:build_phase

endclass:spi_agent_top