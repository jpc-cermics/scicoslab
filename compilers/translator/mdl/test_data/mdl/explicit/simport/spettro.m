% Funzione per il calcolo normalizzato dello spettro di un segnale

function spettro(t,x)
close all

% calcolo del vettore delle frequenze

f=0:1/t(length(t)):1/t(2);
f=f';

% calcolo della Fast Fourier Transform

Y=fft(x);

% calcolo dello densità spettrale di potenza normalizzato
% che permette di ottenere un'ampiezza unitaria dello spettro
% per una sinusoide di ampiezza unitaria

P=2*abs(Y)/length(Y);
plot(f(1:ceil(length(f)/2)),P(1:ceil(length(P)/2))),grid

xlabel('Frequenza [Hz]')
ylabel('X(j2 \pi f)')
title('Spettro di potenza normalizzato')
