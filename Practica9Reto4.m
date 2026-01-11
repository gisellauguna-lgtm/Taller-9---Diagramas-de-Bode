clc; clear; close all;


R = 100;               
L = 159.15e-3;         
C = 15.915e-6;         


N = 2000;
w = logspace(0,6,N);       
s = 1j*w;                


H = R ./ (R + s*L + 1./(s*C));  %Función de transferencia

% Magnitud y fase

mag = abs(H);
phase = angle(H) * 180/pi;
mag_dB = 20*log10(mag);


% Frecuencias de corte (-3 dB)

mag_max = max(mag_dB);
level_3dB = mag_max - 3;

idx = find(mag_dB >= level_3dB);  

w1 = w(idx(1));                   % Corte inferior
w2 = w(idx(end));                 % Corte superior

f1 = w1/(2*pi);
f2 = w2/(2*pi);


% Frecuencia central

w0 = sqrt(w1*w2);
f0 = w0/(2*pi);


% Diagrama de Bode manual

figure
subplot(2,1,1)
semilogx(w, mag_dB, 'LineWidth', 1.5)
hold on
yline(level_3dB, '--r', '-3 dB')
xline(w1, '--k', 'f_1')
xline(w2, '--k', 'f_2')
grid on
ylabel('Magnitud (dB)')
title('Diagrama de Bode Manual - Filtro Pasa Banda RLC')

subplot(2,1,2)
semilogx(w, phase, 'LineWidth', 1.5)
xline(w1, '--k')
xline(w2, '--k')
grid on
ylabel('Fase (°)')
xlabel('Frecuencia (rad/s)')

% Resultados 
fprintf('Filtro pasa-banda RLC (Bode manual)\n');
fprintf('-----------------------------------\n');
fprintf('Frecuencia de corte inferior:\n');
fprintf('  w1 = %.2f rad/s | f1 = %.2f Hz\n\n', w1, f1);

fprintf('Frecuencia de corte superior:\n');
fprintf('  w2 = %.2f rad/s | f2 = %.2f Hz\n\n', w2, f2);

fprintf('Frecuencia central:\n');
fprintf('  w0 = %.2f rad/s | f0 = %.2f Hz\n\n', w0, f0);


% Márgenes de ganancia y fase

s_tf = tf('s');
H_tf = R / (R + s_tf*L + 1/(s_tf*C));

[GM, PM, Wcg, Wcp] = margin(H_tf);

fprintf('Márgenes de estabilidad:\n');
if isinf(GM)
    fprintf('  Margen de ganancia: Infinito\n');
else
    fprintf('  Margen de ganancia: %.2f dB\n', 20*log10(GM));
end
fprintf('  Margen de fase: %.2f grados\n\n', PM);

% Diagrama de márgenes

figure
margin(H_tf)
grid on
title('Márgenes de ganancia y fase - Filtro Pasa Banda')

