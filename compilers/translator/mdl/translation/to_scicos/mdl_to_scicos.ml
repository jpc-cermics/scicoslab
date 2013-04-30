
module ScicosLab : LANGUAGE = struct
  let language_name = "ScicosLab";;
  type scicos_for_simulink =
    | Simulink_Interpolation_n_D
    | Arithmetic of
    | Scope
    ...
;;
  let block_name_of = function
  (* Gives the true name of the implemented block in Scicos. *)
    | Interpolation_n_D -> string_of (Simulink_Interpolation_n_D)
    ...
;;
  let string_of_scicos_block_type = function
    | _ -> "toto"
    | Interpolation_n_D -> string_of (Simulink_Interpolation_n_D)
    | Lookup_n_D -> "Lookup_n_D"
    | M_S_Function -> "M_S_Function"
    | S_Function -> "S_Function"
    | Abs -> Arithmetic "abs"
    | ActionPort -> "ActionPort"
    | Assignment -> "Assignment"
    | Backlash -> "Backlash"
    | Bias -> "Bias"
    | BusAssignment -> "BusAssignment"
    | BusCreator -> "BusCreator"
    | BusSelector -> "BusSelector"
    | Clock -> "Clock"
    | CombinatorialLogic -> "CombinatorialLogic"
    | ComplexToMagnitudeAngle -> "ComplexToMagnitudeAngle"
    | ComplexToRealImag -> "ComplexToRealImag"
    | Con
(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
catenate -> "Concatenate"
    | Constant -> "Constant"
    | DataStoreMemory -> "DataStoreMemory"
    | DataStoreRead -> "DataStoreRead"
    | DataStoreWrite -> "DataStoreWrite"
    | DataTypeConversion -> "DataTypeConversion"
    | DeadZone -> "DeadZone"
    | Demux -> "Demux"
    | Derivative -> "Derivative"
    | DigitalClock -> "DigitalClock"
    | DiscreteFilter -> "DiscreteFilter"
    | DiscreteFir -> "DiscreteFir"
    | DiscreteIntegrator -> "DiscreteIntegrator"
    | DiscretePulseGenerator -> "DiscretePulseGenerator"
    | DiscreteStateSpace -> "DiscreteStateSpace"
    | DiscreteTransferFcn -> "DiscreteTransferFcn"
    | DiscreteZeroPole -> "DiscreteZeroPole"
    | Display -> "Display"
    | DotProduct -> "DotProduct"
    | EnablePort -> "EnablePort"
    | Fcn -> "Fcn"
    | FrameConversion -> "FrameConversion"
    | From -> "From"
    | FromFile -> "FromFile"
    | FromWorkspace -> "FromWorkspace"
    | Gain -> "Gain"
    | Goto -> "Goto"
    | GotoTagVisibility -> "GotoTagVisibility"
    | Ground -> "Ground"
    | HitCross -> "HitCross"
    | If -> "If"
    | InitialCondition -> "InitialCondition"
    | Inport -> "Inport"
    | InportShadow -> "InportShadow"
    | Integrator -> "Integrator"
    | Logic -> "Logic"
    | Lookup -> "Lookup"
    | Lookup2D -> "Lookup2D"
    | LookupNDDirect -> "LookupNDDirect"
    | MATLABFcn -> "MATLABFcn"
    | MagnitudeAngleToComplex -> "MagnitudeAngleToComplex"
    | Math -> "Math"
    | Memory -> "Memory"
    | Merge -> "Merge"
    | MinMax -> "MinMax"
    | ModelReference -> "ModelReference"
    | MultiPortSwitch -> "MultiPortSwitch"
    | Mux -> "Mux"
    | Outport -> "Outport"
    | PMComponent -> "PMComponent"
    | PMIOPort -> "PMIOPort"
    | PermuteDimensions -> "PermuteDimensions"
    | Polyval -> "Polyval"
    | PreLookup -> "PreLookup"
    | Probe -> "Probe"
    | Product -> "Product"
    | Quantizer -> "Quantizer"
    | RandomNumber -> "RandomNumber"
    | RateLimiter -> "RateLimiter"
    | RateTransition -> "RateTransition"
    | RealImagToComplex -> "RealImagToComplex"
    | Reference -> "Reference"
    | RelationalOperator -> "RelationalOperator"
    | Relay -> "Relay"
    | Reshape -> "Reshape"
    | Rounding -> "Rounding"
    | SampleTimeMath -> "SampleTimeMath"
    | Saturate -> "Saturate"
    | Scope -> "Scope"
    | Selector -> "Selector"
    | SignalGenerator -> "SignalGenerator"
    | SignalSpecification -> "SignalSpecification"
    | SignalViewerScope -> "SignalViewerScope"
    | Signum -> "Signum"
    | Sin -> "Sin"
    | Squeeze -> "Squeeze"
    | StateSpace -> "StateSpace"
    | Step -> "Step"
    | Stop -> "Stop"
    | SubSystem -> "SubSystem"
    | Sum -> "Sum"
    | Switch -> "Switch"
    | SwitchCase -> "SwitchCase"
    | Terminator -> "Terminator"
    | ToFile -> "ToFile"
    | ToWorkspace -> "ToWorkspace"
    | TransferFcn -> "TransferFcn"
    | TransportDelay -> "TransportDelay"
    | TriggerPort -> "TriggerPort"
    | Trigonometry -> "Trigonometry"
    | UnaryMinus -> "UnaryMinus"
    | UniformRandomNumber -> "UniformRandomNumber"
    | UnitDelay -> "UnitDelay"
    | VariableTransportDelay -> "VariableTransportDelay"
    | Width -> "Width"
    | ZeroOrderHold -> "ZeroOrderHold"
    | ZeroPole -> "ZeroPole"
;;
end
;;


type instruction =
   | Create_block of scicos_block_type * graphics* args
   | Evaluate_model of natural
   | ...

and program = instruction list
;;

let generate_scicos_block = function
  | Explicit_block_reference explicit_block_reference ->
  | Explicit_block_regular explicit_block_regular ->
    let bltype = explicit_block_regular.explicit_block_reg_type in
    let scicos_block_type = translate_regular_block_type bltype in
    let args =
      explicit_block_regular.explicit_block_body.explicit_block_arguments in
    let graph =
      explicit_block_regular.explicit_block_body.explicit_block_graphics in
  Create_block (scicos_block_type, graph, args)
;;

let rec print_program_for_scicos = function
  | [] -> ()
  | Evaluate_model i ->
    print_string (Printf.sprintf "mdl=evaluate_model (subsystem_%d)\n" i)

  | Create_block (sbl_type, graph, args) ->
    print_string (Printf.sprintf "blk=instantiate_block(%S)\n" sbl_type)
;;

and print_scicos_block




                           scicos_block_type (1, "poi", true)


 {
  ebb_bindings : explicit_block_bindings;
  ebb_array : explicit_array option;
  ebb_system : explicit_system option;
}

    end

;;
