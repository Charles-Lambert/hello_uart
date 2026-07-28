Proof of concept for UART in hardcaml. Outputs "Hello World!" onto the terminal repeatedly. 

Work in progress. I am new to Ocaml and FPGAs so there are probably things that could be done more idiomatically (e.g. using Dune). 

Requirements (may be incomplete): 
Hardware: Sipeed Tang Nano 20k, USB-C cable

Ocaml: Oxcaml (5.2.0+ox)
	Hardcaml
	Topfind
	Utop

FPGA: Yosys 
	Yowasp
	Nextpnr	

Serial interface:
	Tio

Running (all commands to be run from this directory): 

$ utop

Then inside the repl, run: 

	#use "topfind";;

	#use "run.ml";;
	
	build_and_flash ();;

Watch the output using tio
