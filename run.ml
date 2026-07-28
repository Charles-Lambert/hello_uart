#use "topfind"
#use "circuit_def.ml"
#require "hardcaml"

open Hardcaml

let print_circuit () = Hardcaml.Rtl.print Verilog uart_circuit

let verilog_string = Hardcaml.Rtl.full_hierarchy (Hardcaml.Rtl.create Verilog [uart_circuit]) |> Rope.to_string

let write_circuit () = Stdio.Out_channel.write_all "_build_fpga/uart_test.v" ~data:verilog_string

let build_simulator() = 
        let (simulator : _ Cyclesim.t) = Cyclesim.create uart_circuit in
        let out = Cyclesim.out_port simulator "UART_tx" in
        (simulator, out)

let multi_cycle simulator n = 
        for x=1 to n do
                Cyclesim.cycle simulator
        done

let build () =
        (* Short-circuit AND means that subsequent commands do not get run if one fails*)
        Sys.command "yosys fpga/synth.ys" == 0
        &&
        Sys.command "yowasp-nextpnr-himbaechel-gowin --json _build_fpga/uart_test.json --write _build_fpga/pnr.json --device $DEVICE --vopt family=GW2A-18C --vopt cst=fpga/mic_test.cst" == 0
        &&
        Sys.command "gowin_pack -d GW2A-18C -o _build_fpga/pack.fs _build_fpga/pnr.json" == 0
        

let flash() = Sys.command "openFPGALoader _build_fpga/pack.fs" == 0

let build_and_flash () = (build() && flash(), write_circuit())


