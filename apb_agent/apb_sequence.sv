class apb_sequence extends uvm_sequence#(apb_xtn);

	`uvm_object_utils(apb_sequence)
	env_config env_cfg;
function new(string name="apb_sequence");
	super.new(name);
endfunction:new

endclass:apb_sequence


//seq1
class cpol1_cpha1_lsbfe1_seqs extends apb_sequence;
	`uvm_object_utils(cpol1_cpha1_lsbfe1_seqs)

	bit [7:0] ctrl;

function new(string name="cpol1_cpha1_lsbfe1_seqs");
	super.new(name);
endfunction:new


task body();
	
		if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
		`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

	//repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize() with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1001;})
			finish_item(req);
			req.print();
			
		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0000_0001;})
			finish_item(req);
			req.print();

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);
			req.print();

		end

endtask

endclass:cpol1_cpha1_lsbfe1_seqs



//seq2
class cpol1_cpha0_lsbfe1_seqs extends apb_sequence;
	`uvm_object_utils(cpol1_cpha0_lsbfe1_seqs)

	bit [7:0] ctrl;

function new(string name="cpol1_cpha0_lsbfe1_seqs");
	super.new(name);
endfunction:new


task body();
	//super.body();
	if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
	`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

	//repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);
			req.print();

			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1001;})
			finish_item(req);
			req.print();

			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0000_0001;})
			finish_item(req);
			req.print();

			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);
			req.print();

		end

endtask

endclass:cpol1_cpha0_lsbfe1_seqs


//seq3
class cpol0_cpha1_lsbfe1_seqs extends apb_sequence;
	`uvm_object_utils(cpol0_cpha1_lsbfe1_seqs)

	bit [7:0] ctrl;

function new(string name="cpol0_cpha1_lsbfe1_seqs");
	super.new(name);
endfunction:new


task body();
	super.body();
		if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
	`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

	repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1001;})
			finish_item(req);
			
		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0000_0001;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);

		end

endtask

endclass:cpol0_cpha1_lsbfe1_seqs


//seq4
class cpol0_cpha0_lsbfe1_seqs extends apb_sequence;
	`uvm_object_utils(cpol0_cpha0_lsbfe1_seqs)

	bit [7:0] ctrl;

function new(string name="cpol0_cpha0_lsbfe1_seqs");
	super.new(name);
endfunction:new


task body();
//	super.body();
	if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
	`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

	repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1001;})
			finish_item(req);
			
		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0000_0001;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);

		end

endtask

endclass:cpol0_cpha0_lsbfe1_seqs



//seq5
class cpol1_cpha1_lsbfe0_seqs extends apb_sequence;
	`uvm_object_utils(cpol1_cpha1_lsbfe0_seqs)

	bit [7:0] ctrl;

function new(string name="cpol1_cpha1_lsbfe0_seqs");
	super.new(name);
endfunction:new


task body();
	//super.body();
	if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
	`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

	repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1001;})
			finish_item(req);
			
		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0001_0001;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);

		end

endtask

endclass:cpol1_cpha1_lsbfe0_seqs


//seq6
class cpol1_cpha0_lsbfe0_seqs extends apb_sequence;
	`uvm_object_utils(cpol1_cpha0_lsbfe0_seqs)

	bit [7:0] ctrl;

function new(string name="cpol1_cpha0_lsbfe0_seqs");
	super.new(name);
endfunction:new


task body();
//	super.body();
		if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
	`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

	repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1001;})
			finish_item(req);
			
		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0000_0001;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);

		end

endtask

endclass:cpol1_cpha0_lsbfe0_seqs


//seq7
class cpol0_cpha1_lsbfe0_seqs extends apb_sequence;
	`uvm_object_utils(cpol0_cpha1_lsbfe0_seqs)

	bit [7:0] ctrl;

function new(string name="cpol0_cpha1_lsbfe0_seqs");
	super.new(name);
endfunction:new


task body();
	//super.body();
		if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
	`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

	repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1001;})
			finish_item(req);
			
		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0000_0001;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);

		end

endtask

endclass:cpol0_cpha1_lsbfe0_seqs


//seq8
class cpol0_cpha0_lsbfe0_seqs extends apb_sequence;
	`uvm_object_utils(cpol0_cpha0_lsbfe0_seqs)

	bit [7:0] ctrl;

function new(string name="cpol0_cpha0_lsbfe0_seqs");
	super.new(name);
endfunction:new

task body();
	super.body();
		if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
	`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

	repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1001;})
			finish_item(req);
			
		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0000_0001;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);

		end

endtask

endclass:cpol0_cpha0_lsbfe0_seqs



//read sequence 
//data register

class apb_data_read_seqs extends apb_sequence;
	`uvm_object_utils(apb_data_read_seqs)
		
function new(string name="apb_data_read_seqs");
	super.new(name);
endfunction


task body();
	//repeat(1)
	//begin
		req=apb_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b0;PADDR_i==3'b101;})
		finish_item(req);
//	end
endtask

endclass:apb_data_read_seqs

//seq8
class low_power_mode_seqs extends apb_sequence;
	`uvm_object_utils(low_power_mode_seqs)

	bit [7:0] ctrl;

function new(string name="low_power_mode_seqs");
	super.new(name);
endfunction:new

task body();
//	super.body();
		if(!uvm_config_db#(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
	`uvm_fatal("CPOL1_CPHA1_LSBFE1_SEQS","cannot get() the bit[7:0] config are you set properly?")

///	repeat(1)
	//	begin
			req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b000;PWDATA_i==ctrl;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b001;PWDATA_i==8'b0001_1011;})
			finish_item(req);
			
		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b010;PWDATA_i==8'b0000_0001;})
			finish_item(req);

		//	req=apb_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize()with{PRESET_n==1'b1;PWRITE_i==1'b1;PADDR_i==3'b101;})
			finish_item(req);

	//	end

endtask

endclass:low_power_mode_seqs


