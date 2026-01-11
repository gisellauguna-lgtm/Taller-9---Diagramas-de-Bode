clc; clear; close all;

% Filtro pasa banda
R2 = 100;              
L2 = 159.15e-3;          
C2 = 15.915e-6;           

s = tf('s');

% Función de transferencia 
H2 = R2 / (R2 + s*L2 + 1/(s*C2));

figure
bode(H2)
grid on
title('Diagrama de Bode - Filtro pasa banda')

