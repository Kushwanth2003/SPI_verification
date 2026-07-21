class apb_agent_top extends uvm_env;
	`uvm_component_utils(apb_agent_top)
	apb_agent apb_agt[];
	env_config env_cfg;
	
	
function new(string name="apb_agent_top",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);
		if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfg))
	`uvm_fatal("APB_AGENT_TOP","cannot get() the env_config are you set proprely?")
	if(env_cfg.has_apb_agt)
//	begin
		apb_agt=new[env_cfg.apb_no_of_duts];
		foreach(apb_agt[i])
		begin
			apb_agt[i]=apb_agent::type_id::create($sformatf("apb_agt[%0d]",i),this);
			uvm_config_db#(apb_config)::set(this,$sformatf("apb_agt[%0d]*",i),"apb_config",env_cfg.apb_cfg[i]);
			
		end
//	end
	super.build_phase(phase);

endfunction:build_phase

endclass:apb_agent_top