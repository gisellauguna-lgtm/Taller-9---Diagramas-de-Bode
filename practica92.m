
clc; clear; close all
R1 = 10e3;
R2 = 10e3;
R3 = 10e3;
R4 = 10e3;

C2 = 1e-6;
C1 = 1e-12;

s = tf('s');

G = (R4/R3)*(R2/R1)*((s*R1*C1 + 1)/(s*R2*C2 + 1)); %Función de transferencia

N = 1000;
w = logspace(1,9,N);  
[mag, phase] = bode(G, w);
mag = squeeze(mag);        
phase = squeeze(phase);    
mag_dB = 20*log10(mag);    


% Diagrama de Bode
figure
subplot(2,1,1)
semilogx(w, mag_dB, 'LineWidth', 1.5)
hold on
yline(-3, '--r', '-3 dB');
grid on
ylabel('Magnitud (dB)')
title('Diagrama de Bode')


subplot(2,1,2)
semilogx(w, phase, 'LineWidth', 1.5)
grid on
ylabel('Fase (°)')
xlabel('Frecuencia (rad/s)')


% Frecuencia de corte (-3 dB)

idx = find(mag_dB <= -3, 1, 'first');
wc = w(idx);       
fc = wc/(2*pi);      

fprintf('Frecuencia de corte (-3 dB):\n');
fprintf('  wc = %.2f rad/s\n', wc);
fprintf('  fc = %.2f Hz\n\n', fc);


% Márgenes de ganancia y fase

[GM, PM, Wcg, Wcp] = margin(G);

fprintf('Márgenes de estabilidad:\n');

if isinf(GM)
    fprintf('  Margen de ganancia: Infinito\n');
else
    fprintf('  Margen de ganancia: %.2f dB\n', 20*log10(GM));
end

fprintf('  Margen de fase: %.2f grados\n', PM);

% Diagrama de márgenes

figure
margin(G)
grid on
title('Márgenes de ganancia y fase')



