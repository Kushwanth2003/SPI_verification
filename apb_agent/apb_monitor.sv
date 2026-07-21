class apb_monitor extends uvm_monitor;

	`uvm_component_utils(apb_monitor)
	uvm_analysis_port #(apb_xtn)apb_mon_port;
	apb_config apb_cfg;
	virtual apb_inff in0;
	apb_xtn req;

function new(string name="apb_monitor",uvm_component parent);
	super.new(name,parent);
	apb_mon_port=new("apb_mon_port",this);
endfunction:new

function void build_phase(uvm_phase phase);
	super.build_phase(phase);

	if(!uvm_config_db#(apb_config)::get(this,"","apb_config",apb_cfg))
	`uvm_fatal("APB_MONITOR","cannot get() the config are you set it properly?");
	endfunction

function void connect_phase(uvm_phase phase);
	in0=apb_cfg.in0;
endfunction

task run_phase(uvm_phase phase);
	forever
		begin
			collect_data();
		end
endtask

task collect_data();
	req=apb_xtn::type_id::create("req");
	@(in0.apb_mon_cb);
	wait(in0.apb_mon_cb.PENABLE_i && in0.apb_mon_cb.PREADY_o)
	req.PRESET_n=in0.apb_mon_cb.PRESET_n;
	req.PADDR_i=in0.apb_mon_cb.PADDR_i;
	req.PWRITE_i=in0.apb_mon_cb.PWRITE_i;
	req.PSEL_i=in0.apb_mon_cb.PSEL_i;
	req.PENABLE_i=in0.apb_mon_cb.PENABLE_i;
		
//	@(in0.apb_mon_cb);
	if(in0.apb_mon_cb.PWRITE_i)
		//begin
		req.PWDATA_i=in0.apb_mon_cb.PWDATA_i;
	//	end
	else
	
		req.PRDATA_o=in0.apb_mon_cb.PRDATA_o;
		req.PREADY_o=in0.apb_mon_cb.PREADY_o;
		req.PSLVERR_o=in0.apb_mon_cb.PSLVERR_o;
	`uvm_info(get_type_name(),$sformatf("Printing from APB monitor %s",req.sprint()),UVM_LOW)

		apb_mon_port.write(req);
endtask

	
endclass:apb_monitor
