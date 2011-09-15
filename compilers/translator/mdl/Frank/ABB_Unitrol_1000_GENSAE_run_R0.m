% Filename: ABB_Unitrol_1000_GENSAE_run_R0.m
%
% This m.file runs the model "ABB_Unitrol_1000_GENSAE_R0.mdl" and plots a series
% of output data in figure windows.
%
% Written by:   Andrew Halley
% When:         29/12/2010
% Project:      Butlers Gorge AVR Replacement

clc;
clear all;
%close all;
warning('off','MATLAB:dispatcher:InexactCaseMatch');
set(0,'DefaulttextInterpreter','none');                 % Gets rid of subscript when underscore character is used

start_time      = 0;
stop_time       = 20.0;
stepup_time     = 1.0;
stepdown_time   = 10.0;

% Initial conditions for step response tests...

Vt_init         = [1.0];
Vt_step         = [0.05];

for n = 1:1
    
    % Load Simulink parameters
    
    ABB_Unitrol_1000_GENSAE_Parameters_R0;
    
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
    
    % Simulate the model    

    sim('ABB_Unitrol_1000_GENSAE_R0');
    %sim('ABB_Unitrol_Modified_1000_GENSAE_R0');
    
    % Plot results

%     bigfig;
    figure
    hold on;
    box on;
    plot(tout,sim_Vt,'r');
    legend('Simulated Vt',1);
    title(['Offline Step Response Analysis - Butlers Gorge 2011 '],'FontSize',12,'FontWeight','bold');
    xlabel('Time (secs)');
    ylabel('Terminal Voltage (p.u)');
    xlim([0 stop_time]);
    text(10,1.07,['Vp = ',num2str(Vp),', Ta = ',num2str(Ta),', Tb = ',num2str(Tb)]);
    ylim([0.92, 1.08]);
    
%     bigfig;
     
    figure
    subplot(2,2,1);
    hold on;
    box on;
    plot(tout,sim_Vt,'r');
    legend('Simulated Vt',1);
    title(['Offline Step Response Analysis - Butlers Gorge 2011 '],'FontSize',12,'FontWeight','bold');
    xlabel('Time (secs)');
    ylabel('Terminal Voltage (p.u)');
    xlim([0 stop_time]);
    
    subplot(2,2,2);
    hold on;
    box on;
    plot(tout,sim_Efd,'r');
    legend('Simulated Output',1);
    xlabel('Time (secs)');
    ylabel('Field Voltage (p.u)');
    xlim([0 stop_time]);

    subplot(2,2,3);
    hold on;
    box on;
    plot(tout,sim_VR,'r');
    legend('Simulated AVR Output',1);
    xlabel('Time (secs)');
    ylabel('Regulator Output (p.u)');
    xlim([0 stop_time]);
       
    subplot(2,2,4);
    hold on;
    box on;
    plot(tout,sim_Integ,'r');
    plot(tout,sim_PI,'b');
    plot(tout,sim_Deriv,'g');
    plot(tout,sim_Limit,'m');
    legend('Integrator','P+I','Deriv output','Limit Signal',1);
    xlabel('Time (secs)');
    ylabel('Regulator internal signals (p.u)');
    xlim([0 stop_time]);

end;