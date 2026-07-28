#use "topfind"

#require "hardcaml"

open Hardcaml
open Hardcaml.Signal

let clock = Hardcaml.Signal.input "clock" 1

let spec = Hardcaml.Signal.Reg_spec.create ~clock ~clear:gnd ()

let enable_counter =
  reg_fb
  (spec)
  ~enable:vdd
  ~width:10
  ~initialize_to:(Bits.of_int_trunc ~width:10 0)
  ~f:(mod_counter ~max:(234 - 1))

let sample_hold input ~enable =
  reg
  (spec)
  ~enable:enable input

let enable_flag = 
  enable_counter ==:. 1

let cycles = 22 - 1

let bit_counter =
  reg_fb
  (spec)
  ~enable:enable_flag
  ~initialize_to:(Bits.of_int_trunc ~width:11 0)
  ~width:11
  ~f:(mod_counter ~max:(cycles))

let frame_flag = bit_counter ==:. cycles

let text = Bits.of_ascii_string_msb "Hello World!"

let text_buffer input= 
        reg_fb 
        (spec)
        ~enable:(frame_flag &&: enable_flag)
        ~initialize_to:input
        ~width:(12 * 8)
        ~f:(fun d -> rotl d ~by:8)

let payload input = reverse (select input ~high:(8 - 1) ~low:0)

let frame input= 
        of_string "0" @: input

let buffer input= 
  reg_fb
  (spec)
(*  ~reset_to: (to_bits payload) *)
  ~enable:enable_flag
  ~width:9
  ~initialize_to:(Bits.zero 9)
  ~f:(fun d -> mux2 frame_flag
                 input
                 ((lsbs d) @: (of_string "1") ))

let current_bit = text |> text_buffer |> payload |> frame |> buffer |> msb

let tx = Hardcaml.Signal.output "UART_tx" (current_bit)

let uart_circuit = Hardcaml.Circuit.create_exn ~name:"uart_test" [tx]

