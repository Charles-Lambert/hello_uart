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

(* let payload =
       reg_fb 
        (spec)        
       ~enable:(frame_flag &&: enable_flag)
       ~initialize_to:(Bits.of_ascii_string_lsb "M") 
       ~width:8
       ~f:(fun d -> d +:. 0)
*)

let text_buffer = 
        reg_fb 
        (spec)
        ~enable:(frame_flag &&: enable_flag)
        ~initialize_to:text
        ~width:(12 * 8)
        ~f:(fun d -> rotl d ~by:8)

let payload =reverse( select text_buffer ~high:(8 - 1) ~low:0)

let frame = 
        of_string "0" @: payload

let buffer = 
  reg_fb
  (spec)
(*  ~reset_to: (to_bits payload) *)
  ~enable:enable_flag
  ~width:9
  ~initialize_to:(Bits.zero 9)
  ~f:(fun d -> mux2 frame_flag
                 frame
                 ((lsbs d) @: (of_string "1") ))

let current_bit = msb buffer

let tx = Hardcaml.Signal.output "UART_tx" (current_bit)

let led_circuit = Hardcaml.Circuit.create_exn ~name:"led_counter" [tx]

