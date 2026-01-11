clc; clear; close all;
%filtro pasa alto
R = 100;                 
L = 112.54e-3;           
C = 22.5e-6;             

s = tf('s');

H = (s*L) / (R + s*L + 1/(s*C)); %función de transferencia

figure
bode(H)
grid on
title('Diagrama de Bode - Filtro Pasa Alto')
