(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2009 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

type block_type =
   | Interpolation_n_D | Lookup_n_D | M_S_Function | S_Function
   | Abs
   | ActionPort
   | Actuator
   | Assertion
   | Assignment
   | Backlash
   | Bias
   | BusAssignment
   | BusCreator
   | BusSelector
   | BusToVector
   | Clock
   | CombinatorialLogic
   | ComplexToMagnitudeAngle
   | ComplexToRealImag
   | Concatenate
   | Constant
   | DataStoreMemory
   | DataStoreRead
   | DataStoreWrite
   | DataTypeConversion
   | DeadZone
   | Delay
   | Demux
   | Derivative
   | DigitalClock
   | DiscreteFilter
   | DiscreteFir
   | DiscreteIntegrator
   | DiscretePulseGenerator
   | DiscreteStateSpace
   | DiscreteTransferFcn
   | DiscreteZeroPole
   | Display
   | DotProduct
   | ElementaryMath
   | EnablePort
   | Fcn
   | ForIterator
   | FrameConversion
   | From
   | FromFile
   | FromWorkspace
   | Gain
   | Goto
   | GotoTagVisibility
   | Ground
   | HitCross
   | If
   | InitialCondition
   | Inport
   | InportShadow
   | Integrator
   | Logic
   | Lookup
   | Lookup2D
   | LookupNDDirect
   | MATLABFcn
   | MagnitudeAngleToComplex
   | Math
   | Memory
   | Merge
   | MinMax
   | ModelReference
   | MultiPortSwitch
   | Mux
   | Outport
   | PMComponent
   | PMIOPort
   | PermuteDimensions
   | Polyval
   | PreLookup
   | Probe
   | Product
   | Quantizer
   | RandomNumber
   | RateLimiter
   | RateTransition
   | RealImagToComplex
   | Reference
   | RelationalOperator
   | Relay
   | Reshape
   | Rounding
   | SampleTimeMath
   | Saturate
   | Scope
   | Selector
   | Sensor
   | SignalConversion
   | SignalFromWorkspace
   | SignalGenerator
   | SignalSpecification
   | SignalToWorkspace
   | SignalViewerScope
   | Signum
   | Sin
   | Sqrt
   | Squeeze
   | StateSpace
   | Step
   | Stop
   | SubSystem
   | Sum
   | Switch
   | SwitchCase
   | Terminator
   | ToFile
   | ToWorkspace
   | TransferFcn
   | TransportDelay
   | TriggerPort
   | Trigonometry
   | UnaryMinus
   | UniformRandomNumber
   | UnitDelay
   | VariableTransportDelay
   | Width
   | WhileIterator
   | ZeroOrderHold
   | ZeroPole
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
