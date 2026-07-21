class scoreboard extends uvm_scoreboard;

	`uvm_component_utils(scoreboard)

	uvm_tlm_analysis_fifo#(apb_xtn)fifo_apb[];
	uvm_tlm_analysis_fifo#(spi_xtn)fifo_spi[];

	env_config env_cfg;
	
	apb_xtn apb_cov_data;
	spi_xtn spi_cov_data;
	
	apb_xtn a_xtn;
	spi_xtn s_xtn;

	int data_verified_cnt;
	

covergroup apb_cover_group;
	option.per_instance=1;
	Reset:coverpoint apb_cov_data.PRESET_n{bins rst={0,1};}

	addr:coverpoint apb_cov_data.PADDR_i{bins addr[]={0,1,2,3,5};}

	selx:coverpoint apb_cov_data.PSEL_i{bins sel={0,1};}

	enable:coverpoint apb_cov_data.PENABLE_i{bins enb[]={0,1};}

	Write:coverpoint apb_cov_data.PWRITE_i{bins wrt[]={0,1};}

	ready:coverpoint apb_cov_data.PREADY_o{bins rd[]={0,1};}

	error:coverpoint apb_cov_data.PSLVERR_o{bins err={0,1};}

	wdata:coverpoint apb_cov_data.PWDATA_i{bins wdata_low={[8'h00:8'h7f]};
					
						bins wdata_high={[8'h00:8'hff]};}

	rdata:coverpoint apb_cov_data.PRDATA_o{bins rdata_low={[8'h00:8'h7f]};
						bins rdata_high={[8'h00:8'hff]};}

	selx_enable:cross selx,enable;

	selx_enable_ready:cross selx,enable,ready;
endgroup

covergroup spi_cover_group;
	option.per_instance=1;
	ss:coverpoint spi_cov_data.ss_o{bins ss={0,1};}

	miso:coverpoint spi_cov_data.miso_i{bins miso_low={[8'h00:8'h7f]};
						bins miso_high={[8'h00:8'hff]};}

	mosi:coverpoint spi_cov_data.mosi_o{bins mosi_low={[8'h00:8'h7f]};
						bins mosi_high={[8'h00:8'hff]};}
endgroup

function new(string name="scoreboard",uvm_component parent);
	super.new(name,parent);
	apb_cover_group=new();
	spi_cover_group=new();
endfunction:new

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfg))	
	`uvm_fatal("SCOREBOARD","cannot get() the config are you set it properly")

	fifo_apb=new[env_cfg.apb_no_of_duts];
	
	foreach(fifo_apb[i])
		fifo_apb[i]=new($sformatf("fifo_apb[%0d]",i),this);
		
		
	fifo_spi=new[env_cfg.spi_no_of_duts];

	foreach(fifo_spi[i])
		fifo_spi[i]=new($sformatf("fifo_spi[%0d]",i),this);
		
endfunction

task run_phase(uvm_phase phase);
	fork
		begin
			forever
				begin
					fifo_apb[0].get(a_xtn);
					apb_cov_data=new a_xtn;
					apb_cover_group.sample();
					`uvm_info(get_type_name(),$sformatf("Scoreboard1 :apb_xtn = %s",a_xtn.sprint()),UVM_LOW)
					compare_data();
				end
		end
		begin
			forever
				begin
					fifo_spi[0].get(s_xtn);
					spi_cov_data=new s_xtn;
					spi_cover_group.sample();
					`uvm_info(get_type_name(),$sformatf("Scoreboard :spi_xtn = %s",s_xtn.sprint()),UVM_LOW)
					compare_data1();
				end
		end
	join
endtask

task compare_data1();
	wait(s_xtn!=null);
	wait(a_xtn!=null);

	if(a_xtn.PWRITE_i && (a_xtn.PADDR_i==3'b101))
		begin
			$display("---------------scoreboard report-----------------");
			if(a_xtn.PWDATA_i == s_xtn.mosi_o)
				`uvm_info(get_type_name(),"mosi data comparision is successful",UVM_LOW)
			else
				`uvm_error(get_type_name(),"mosi data comparision is failed")
		//	`uvm_info(get_type_name(),$sformatf("Scoreboard1 : \n apb_trans = \n%s",a_xtn.sprint()),UVM_LOW)

		end
//	data_verified_cnt++;
endtask

task compare_data();
//	wait(s_xtn!=null);
	wait(a_xtn!=null);
	if(!a_xtn.PWRITE_i && (a_xtn.PADDR_i==3'b101))
		begin
			$display("--------------------scoreboard report--------------------");
			if(a_xtn.PRDATA_o == s_xtn.miso_i)
			`uvm_info(get_type_name(),"miso data comparision is successful",UVM_LOW)
			else
			`uvm_error(get_type_name(),"miso data comparision is failed")		
//	`uvm_info(get_type_name(),$sformatf("Scoreboard1 : \n apb_trans = \n%s",a_xtn.sprint()),UVM_LOW)

		end
	data_verified_cnt++;
endtask

function void report_phase(uvm_phase phase);
	super.report_phase(phase);
	`uvm_info(get_type_name(),$sformatf("SPI_SCOREBOARD: the no of comparision in scoreboard are %0d",data_verified_cnt),UVM_LOW)
endfunction

endclass:scoreboard
