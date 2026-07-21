class test extends uvm_test;
	`uvm_component_utils(test)
	env envh;
	env_config env_cfg;

	apb_config apb_cfg[];
	spi_config spi_cfg[];
	
	int apb_no_of_agents=2;
	int spi_no_of_agents=2;

	bit[7:0]ctrl=8'b1111_1111;

function new(string name="test",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	env_cfg=env_config::type_id::create("env_cfg");


	apb_cfg=new[apb_no_of_agents];
	spi_cfg=new[spi_no_of_agents];
	env_cfg.apb_cfg=new[apb_no_of_agents];
	env_cfg.spi_cfg=new[spi_no_of_agents];

	env_cfg.apb_no_of_duts=apb_no_of_agents;
	env_cfg.spi_no_of_duts=spi_no_of_agents;

		foreach(apb_cfg[i])
		begin
			apb_cfg[i]=apb_config::type_id::create($sformatf("apb_cfg[%0d]",i));
			apb_cfg[i].is_active=UVM_ACTIVE;
			if(!uvm_config_db#(virtual apb_inff)::get(this,"","virtual apb_inff",apb_cfg[i].in0))
			`uvm_fatal("TEST","cannot get() config are you set it properly")
			env_cfg.apb_cfg[i]=apb_cfg[i];
		end
		foreach(spi_cfg[i])
		begin
			spi_cfg[i]=spi_config::type_id::create($sformatf("spi_cfg[%0d]",i));
			spi_cfg[i].is_active=UVM_ACTIVE;
			if(!uvm_config_db#(virtual spi_inff)::get(this,"","virtual spi_inff",spi_cfg[i].in1))
			`uvm_fatal("TEST","cannot get() config are you set it properly")
			env_cfg.spi_cfg[i]=spi_cfg[i];
		end
	
			
	
		envh=env::type_id::create("envh",this);
	uvm_config_db#(env_config)::set(this,"*","env_config",env_cfg);
	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);


endfunction:build_phase

function void end_of_elaboration_phase(uvm_phase phase);
	super.end_of_elaboration_phase(phase);
	uvm_top.print_topology();
endfunction:end_of_elaboration_phase

endclass:test

//test case 1
class test_cpol1_cpha1_lsbfe1_seqs extends test;
	`uvm_component_utils(test_cpol1_cpha1_lsbfe1_seqs)

	cpol1_cpha1_lsbfe1_seqs apb_seq1;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;
	bit[7:0]ctrl=8'b1111_1111;

function new(string name="test_cpol1_cpha1_lsbfe1_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);
	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
	apb_seq1=cpol1_cpha1_lsbfe1_seqs::type_id::create("apb_seq1");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	read_seq=apb_data_read_seqs::type_id::create("read_seq");
endfunction:build_phase

task run_phase(uvm_phase phase);
//	begin
//	super.run_phase(phase);
	begin
	phase.raise_objection(this);
		begin
		apb_seq1.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#10000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#500;
		end
	phase.drop_objection(this);
	end
//	end
endtask

endclass:test_cpol1_cpha1_lsbfe1_seqs

//test case2

class test_cpol1_cpha0_lsbfe1_seqs extends test;
	`uvm_component_utils(test_cpol1_cpha0_lsbfe1_seqs)

	cpol1_cpha0_lsbfe1_seqs apb_seq2;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;

	bit[7:0]ctrl=8'b1111_1011;

function new(string name="test_cpol1_cpha0_lsbfe1_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);
	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
	apb_seq2=cpol1_cpha0_lsbfe1_seqs::type_id::create("apb_seq2");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	read_seq=apb_data_read_seqs::type_id::create("read_seq");

endfunction:build_phase

task run_phase(uvm_phase phase);

	phase.raise_objection(this);
		apb_seq2.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#100000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#100;
	phase.drop_objection(this);
endtask

endclass:test_cpol1_cpha0_lsbfe1_seqs


//test case3

class test_cpol0_cpha1_lsbfe1_seqs extends test;
	`uvm_component_utils(test_cpol0_cpha1_lsbfe1_seqs)

	cpol0_cpha1_lsbfe1_seqs apb_seq3;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;

	bit[7:0]ctrl=8'b1111_0111;

function new(string name="test_cpol0_cpha1_lsbfe1_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);
	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
	apb_seq3=cpol0_cpha1_lsbfe1_seqs::type_id::create("apb_seq3");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	read_seq=apb_data_read_seqs::type_id::create("read_seq");

endfunction:build_phase

task run_phase(uvm_phase phase);

	phase.raise_objection(this);
		apb_seq3.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#10000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#100;
	phase.drop_objection(this);
endtask

endclass:test_cpol0_cpha1_lsbfe1_seqs

//test case4

class test_cpol0_cpha0_lsbfe1_seqs extends test;
	`uvm_component_utils(test_cpol0_cpha0_lsbfe1_seqs)

	cpol0_cpha0_lsbfe1_seqs apb_seq4;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;

	bit[7:0]ctrl=8'b1111_0011;

function new(string name="test_cpol0_cpha0_lsbfe1_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);
	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
	apb_seq4=cpol0_cpha0_lsbfe1_seqs::type_id::create("apb_seq4");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	read_seq=apb_data_read_seqs::type_id::create("read_seq");

endfunction:build_phase

task run_phase(uvm_phase phase);

	phase.raise_objection(this);
		apb_seq4.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#100000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#100;		
	phase.drop_objection(this);
endtask

endclass:test_cpol0_cpha0_lsbfe1_seqs


//test case 5
class test_cpol1_cpha1_lsbfe0_seqs extends test;
	`uvm_component_utils(test_cpol1_cpha1_lsbfe1_seqs)

	cpol1_cpha1_lsbfe0_seqs apb_seq5;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;

	bit[7:0]ctrl=8'b1111_1110;

function new(string name="test_cpol1_cpha1_lsbfe0_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);
	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
	apb_seq5=cpol1_cpha1_lsbfe0_seqs::type_id::create("apb_seq5");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	read_seq=apb_data_read_seqs::type_id::create("read_seq");

endfunction:build_phase

task run_phase(uvm_phase phase);
	super.run_phase(phase);
	phase.raise_objection(this);
		apb_seq5.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#1000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#100;
	phase.drop_objection(this);
endtask

endclass:test_cpol1_cpha1_lsbfe0_seqs

//test case6

class test_cpol1_cpha0_lsbfe0_seqs extends test;
	`uvm_component_utils(test_cpol1_cpha0_lsbfe0_seqs)

	cpol1_cpha0_lsbfe0_seqs apb_seq6;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;

	bit[7:0]ctrl=8'b1111_1010;

function new(string name="test_cpol1_cpha0_lsbfe0_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);
	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);

	
	apb_seq6=cpol1_cpha0_lsbfe0_seqs::type_id::create("apb_seq6");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	
	read_seq=apb_data_read_seqs::type_id::create("read_seq");
	

endfunction:build_phase

task run_phase(uvm_phase phase);

	phase.raise_objection(this);
		apb_seq6.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#100000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#100;
	phase.drop_objection(this);
endtask

endclass:test_cpol1_cpha0_lsbfe0_seqs


//test case7

class test_cpol0_cpha1_lsbfe0_seqs extends test;
	`uvm_component_utils(test_cpol0_cpha1_lsbfe0_seqs)

	cpol0_cpha1_lsbfe0_seqs apb_seq7;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;
	
	bit[7:0]ctrl=8'b1111_0110;

function new(string name="test_cpol0_cpha1_lsbfe0_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);

	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
	apb_seq7=cpol0_cpha1_lsbfe0_seqs::type_id::create("apb_seq7");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	read_seq=apb_data_read_seqs::type_id::create("read_seq");


endfunction:build_phase

task run_phase(uvm_phase phase);

	phase.raise_objection(this);
		apb_seq7.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#1000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#100;
	phase.drop_objection(this);
endtask

endclass:test_cpol0_cpha1_lsbfe0_seqs

//test case8

class test_cpol0_cpha0_lsbfe0_seqs extends test;
	`uvm_component_utils(test_cpol0_cpha0_lsbfe0_seqs)

	cpol0_cpha0_lsbfe0_seqs apb_seq8;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;
	
	bit[7:0]ctrl=8'b1111_0010;

function new(string name="test_cpol0_cpha0_lsbfe0_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);

	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
	apb_seq8=cpol0_cpha0_lsbfe0_seqs::type_id::create("apb_seq8");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	read_seq=apb_data_read_seqs::type_id::create("read_seq");

endfunction:build_phase

task run_phase(uvm_phase phase);

	phase.raise_objection(this);
		apb_seq8.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#100000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#100;
	phase.drop_objection(this);
endtask

endclass:test_cpol0_cpha0_lsbfe0_seqs



//test case9

class test_low_power_mode_seqs extends test;
	`uvm_component_utils(test_low_power_mode_seqs)

	low_power_mode_seqs apb_seq9;
	spi_sequence spi_seq1;
	apb_data_read_seqs read_seq;
	
	bit[7:0]ctrl=8'b1011_0010;

function new(string name="test_low_power_mode_seqs",uvm_component parent);
	super.new(name,parent);
endfunction:new

function void build_phase(uvm_phase phase);	
	super.build_phase(phase);

	uvm_config_db#(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
	apb_seq9=low_power_mode_seqs::type_id::create("apb_seq9");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");
	read_seq=apb_data_read_seqs::type_id::create("read_seq");

endfunction:build_phase

task run_phase(uvm_phase phase);

	phase.raise_objection(this);
		apb_seq9.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
		#1000;
		read_seq.start(envh.apb_top.apb_agt[0].apb_seqrh);
		#100;
	phase.drop_objection(this);
endtask

endclass:test_low_power_mode_seqs



class test_apb_data_read_seqs extends test;
	`uvm_component_utils(test_apb_data_read_seqs)
	apb_data_read_seqs apb_seq9;
	spi_sequence spi_seq1;
	

	function new(string name="test_apb_data_read_seqs",uvm_component parent);
		super.new(name,parent);
	endfunction:new

	task run_phase(uvm_phase phase);
	apb_seq9=apb_data_read_seqs::type_id::create("apb_seq9");
	spi_seq1=spi_sequence::type_id::create("spi_seq1");

	phase.raise_objection(this);
		apb_seq9.start(envh.apb_top.apb_agt[0].apb_seqrh);
		spi_seq1.start(envh.spi_top.spi_agt[0].spi_seqrh);
	phase.drop_objection(this);
endtask

endclass:test_apb_data_read_seqs
	
