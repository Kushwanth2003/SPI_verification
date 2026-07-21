class spi_monitor extends uvm_monitor;
	`uvm_component_utils(spi_monitor)

	uvm_analysis_port#(spi_xtn)spi_mon_port;

	virtual spi_inff in1;

	spi_config spi_cfg;

	bit [7:0]ctrl;
	bit cpha;
	bit cpol;
	bit lsbfe;

function new(string name="spi_monitor",uvm_component parent);
	super.new(name,parent);
	spi_mon_port=new("spi_mon_port",this);
endfunction

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db#(spi_config)::get(this,"","spi_config",spi_cfg))
	`uvm_fatal("SPI_MONITOR","cannot get() the config are you set it properly?")
endfunction

function void connect_phase(uvm_phase phase);
	in1=spi_cfg.in1;
endfunction

task run_phase(uvm_phase phase);
	forever
		begin
			collect_data();
		end
endtask


task collect_data();
		spi_xtn req;
	req=spi_xtn::type_id::create("req");
	if(!uvm_config_db#(bit[7:0])::get(this,"","bit[7:0]",ctrl))
	`uvm_fatal("SPI_MONITOR","cannot get() config are you set it properly?")
	cpha=ctrl[2];
	cpol=ctrl[3];
	lsbfe=ctrl[0];

	wait(!in1.spi_mon_cb.ss_o);
	if(lsbfe)
	begin
		for(int i=0;i<=7;i++)
		begin
		if((!cpol)&&(!cpha)||(cpol)&&(cpha))
		begin
			@(posedge in1.spi_mon_cb.sclk_o)
			begin
			req.miso_i[i]=in1.spi_mon_cb.miso_i;
			req.mosi_o[i]=in1.spi_mon_cb.mosi_o;
			req.ss_o=in1.spi_mon_cb.ss_o;
			end
		end
		else //if((!cpol)&&(cpha)||(cpol)&&(!cpha))
		begin
			@(negedge in1.spi_mon_cb.sclk_o)
			begin
			req.miso_i[i]=in1.spi_mon_cb.miso_i;
			req.mosi_o[i]=in1.spi_mon_cb.mosi_o;
			req.ss_o=in1.spi_mon_cb.ss_o;
			end
		end
end
	end
	else
	begin
		for(int i=7;i>=0;i--)
begin
		if((!cpol)&&(!cpha)||(cpol)&&(cpha))
		begin
			@(posedge in1.spi_mon_cb.sclk_o)
			begin
			req.miso_i[i]=in1.spi_mon_cb.miso_i;
			req.mosi_o[i]=in1.spi_mon_cb.mosi_o;
			req.ss_o=in1.spi_mon_cb.ss_o;
			end
		end
		else //if((!cpol)&&(cpha)||(cpol)&&(!cpha))
		begin
			@(negedge in1.spi_mon_cb.sclk_o)
			begin
			req.miso_i[i]=in1.spi_mon_cb.miso_i;
			req.mosi_o[i]=in1.spi_mon_cb.mosi_o;
			req.ss_o=in1.spi_mon_cb.ss_o;
			end
		end
	end
end
	`uvm_info(get_type_name(),$sformatf("Printing from SPI monitor %s",req.sprint()),UVM_LOW)
	spi_mon_port.write(req);
endtask 

endclass:spi_monitor
