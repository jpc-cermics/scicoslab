% Filename: ABB_Unitrol_1000_GENSAE_run_R0.m
%
% This m.file runs the model "ABB_Unitrol_1000_GENSAE_R0.mdl" and plots a series
% of output data in figure windows.
%
% Written by:   Andrew Halley
% When:         29/12/2010
% Project:      Butlers Gorge AVR Replacement


start_time      = 0;
stop_time       = 20.0;
stepup_time     = 1.0;
stepdown_time   = 10.0;

% Initial conditions for step response tests...

Vt_init         = [1.0];
Vt_step         = [0.05];

n = 1;
    
    % Load Simulink parameters
    
% File: ABB_Unitrol_1000_GENSAE_Parameters_R0.m
%
% This file contains a generic list of parameters for the model titled 
% "ABB_Unitrol_1000_Detailed_ALT_R0.mdl".  The file simulates a Unitrol 1000 AVR
% controller in conjunction with a detailed exciter and alternator model.
% 
% This file should be used as a template file for setting up parameter list
% for specific generators.
%
% Written by:   Andrew Halley
% When:         19th January 2010

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% AVR and exciter parameters %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Tr      =   0.06;           % Measuring time delay

Vp      =   7.3;            % Proportional gain
Ta      =   0.55;           % Integral gain
Kb      =   14.6;           % Derivative gain is a fixed multiple of the proportional gain
Tb      =   2.0;            % Differential time constant
Kq      =   0;              % Reactive current compensation

VRMax   =   7.25;           % AVR output upper limit, VRMAX = 10.1 without neg bias, 7.25 with bias winding
VRMin   =   0.0;            % AVR output lower limit, Unitrol 1000 cant give negative voltage

Nb      =   -0.28;          % Main exciter negative bias winding input, -0.28 bias winding in at present
Te      =   1.6;            % Main exciter time constant
Ke      =   1.0;            % Main exciter feedback

Efdmax  =   999;            % Efd upper ceiling voltage, main exciter output limited only by saturation
Efdmin  =   0;              % Efd lower ceiling voltage, can excite in negative direction if we want

A       =   0.999976049482107;          % Exciter saturation parameter
B       =   0.0722994746525402;         % Exciter saturation parameter

SBASE   =   100;
MBASE   =   15.25;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% GENSAE Alternator model parameters %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Butlers Gorge currently modelled as GENTRA hence some parameters are
% best estimates based on known data.

Tdo     = 5.0;              % Transient open circuit time constant
Tddo    = 0.05;             % D-axis subtransient open circuit time constant

Ld      = 1.310;             % D-axis synchronous reactance (unsaturated)
Ltd     = 0.251;             % D-axis transient reactance (unsaturated)
Lstd    = 0.180;             % D-axis subtransient reactance (unsaturated)

Tqqo    = 0.25;             % Q-axis subtransient reactance (unsaturated)
Lq      = 0.83;             % Q-axis synchronous reactance (unsaturated)
Lstq    = 0.21;             % Q-axis subtransient reactance (unsaturated)

Ll      = 0.14;             % Leakage reactance

S10     = 0.1343;            % Saturation coefficient at 1.0 p.u Vt
S12     = 0.4431;            % Saturation coefficient at 1.2 p.u Vt

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Model calculations

Sx      = log(S12/S10)/log(1.2);



    
    % Initialise Simulink models
      
    qflux_init     = 0;
     
    tdflux_init     = Vt_init(n);
    stdflux_init    = Vt_init(n);
    
    SAT             = Vt_init*S10*(Vt_init.^Sx);
    Ifd_init        = Vt_init + SAT;
    Efd_init        = Ifd_init;
    
    Ve_init = Efd_init;
    
    if Ve_init > A
        Se          = B*((Ve_init-A)^2)/Ve_init;                    % Exciter saturation function
    else
        Se          = 0;
    end;
    
    VR_init         = (Ve_init*Ke) + (Se*Ve_init) - Nb;
    
    Vref_init       = Vt_init; 
    

