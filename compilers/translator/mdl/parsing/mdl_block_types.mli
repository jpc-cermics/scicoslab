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
   | Simport_Unknown
   | Interpolation_n_D | Lookup_n_D | M_S_Function | S_Function
   | Abs
   | ActionPort
   | Actuator
   | ArithShift
   | Assertion
   | Assignment
   | AsynchronousTaskSpecification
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
   | DataTypeDuplicate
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
   | DSPFlip
   | ElementaryMath
   | EnablePort
   | Fcn
   | Find
   | ForEach
   | ForIterator
   | FrameConversion
   | From
   | FromFile
   | FromWorkspace
   | FunctionCallSplit
   | FunctionCallFeedbackLatch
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
   | ManualSwitch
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
   | SecondOrderIntegrator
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
   | Unbuffer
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
