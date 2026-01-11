clc; clear; close all

R = 100;                 
L = 112.54e-3;           
C = 22.5e-6;             

N = 2000;
w = logspace(0,7,N);      % rad/s
s = 1j*w;                % s = jω

H = (s*L) ./ (R + s*L + 1./(s*C)); %Función de transferencia


% Magnitud y fase

mag = abs(H);
phase = angle(H) * 180/pi;     
mag_dB = 20*log10(mag);




% Frecuencia de corte (-3 dB)

mag_max = max(mag_dB);
level_3dB = mag_max - 3;

idx = find(mag_dB >= level_3dB, 1, 'first');
wc = w(idx);
fc = wc / (2*pi);


% Diagrama de Bode manual

figure
subplot(2,1,1)
semilogx(w, mag_dB, 'LineWidth', 1.5)
hold on
yline(level_3dB, '--r', '-3 dB')
xline(wc, '--k', 'f_c')
grid on
ylabel('Magnitud (dB)')
title('Diagrama de Bode Manual - Filtro Pasa Alto RLC')

subplot(2,1,2)
semilogx(w, phase, 'LineWidth', 1.5)
xline(wc, '--k')
grid on
ylabel('Fase (°)')
xlabel('Frecuencia (rad/s)')


% Resultados 
fprintf('Filtro pasa-alto RLC (Bode manual)\n');
fprintf('----------------------------------\n');
fprintf('Frecuencia de corte (-3 dB):\n');
fprintf('  wc = %.2f rad/s\n', wc);
fprintf('  fc = %.2f Hz\n\n', fc);


% Márgenes de ganancia y fase

s_tf = tf('s');
H_tf = (s_tf*L) / (R + s_tf*L + 1/(s_tf*C));

[GM, PM, Wcg, Wcp] = margin(H_tf);

fprintf('Márgenes de estabilidad:\n');

if isinf(GM)
    fprintf('  Margen de ganancia: Infinito\n');
else
    fprintf('  Margen de ganancia: %.2f dB\n', 20*log10(GM));
end
fprintf('  Margen de fase: %.2f grados\n', PM);


% Diagrama de márgenes

figure
margin(H_tf)
grid on
title('Márgenes de ganancia y fase - Filtro Pasa Alto')

