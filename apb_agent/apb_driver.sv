class apb_driver extends uvm_driver#(apb_xtn);

	`uvm_component_utils(apb_driver)
	virtual apb_inff in0;
	apb_config apb_cfg;

function new(string name="apb_driver",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);
	super.build_phase(phase);

	if(!uvm_config_db#(apb_config)::get(this,"","apb_config",apb_cfg))
	`uvm_fatal("APB_DRIVER","cannot get config are you set it properly")

endfunction:build_phase

function void connect_phase(uvm_phase phase);
//	super.connect_phase(phase);
	in0=apb_cfg.in0;
endfunction

task run_phase(uvm_phase phase);
	super.run_phase(phase);

//	phase.raise_objection(this);
//	super.run_phase(phase);
	@(in0.apb_drv_cb);
	in0.apb_drv_cb.PRESET_n<=1'b0;
	repeat(3)
	@(in0.apb_drv_cb);
	in0.apb_drv_cb.PRESET_n<=1'b1;

	forever
		begin
			seq_item_port.get_next_item(req);
			`uvm_info(get_type_name(),$sformatf("Printing from apb driver %s",req.sprint()),UVM_LOW)
			send_to_dut(req);
			seq_item_port.item_done();
		end
//	phase.drop_objection(this);
endtask

task send_to_dut(apb_xtn req);

	@(in0.apb_drv_cb);	
	in0.apb_drv_cb.PRESET_n<=1'b1;
	in0.apb_drv_cb.PADDR_i<=req.PADDR_i;
	in0.apb_drv_cb.PWRITE_i<=req.PWRITE_i;

	in0.apb_drv_cb.PSEL_i<=1'b1;
	in0.apb_drv_cb.PENABLE_i<=1'b0;

	if(req.PWRITE_i)
	in0.apb_drv_cb.PWDATA_i<=req.PWDATA_i;
	@(in0.apb_drv_cb);
	in0.apb_drv_cb.PENABLE_i<=1'b1;
	wait(in0.apb_drv_cb.PREADY_o)

	if(req.PWRITE_i==1'b0)
	req.PRDATA_o=in0.apb_drv_cb.PRDATA_o;
	`uvm_info(get_type_name(),$sformatf("the transaction sent to dut is %s",req.sprint()),UVM_LOW)
	
	in0.apb_drv_cb.PSEL_i<=1'b0;
	in0.apb_drv_cb.PENABLE_i<=1'b0;

endtask

endclass:apb_driver
