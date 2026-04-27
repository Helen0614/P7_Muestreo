[x, fs] = audioread('cplus44.wav');
nx = length(x);

soundsc(x, fs)

figure
plot((0:nx-1)*fs/nx, abs(fft(x)))
title('Espectro señal original codificada')

figure
plot((0:nx-1)/fs, x)
title('Señal original codificada (tiempo)')

% Diseñar un filtro IIR paso bajo con frecuencia de 
% corte 1/12 -> min(0.5/7,0.5/12)*2

K = 7;
L = 12;
Nfir = 50;

h = K * fir1(Nfir, 0.5*2/max(K,L));

% Cambiar la velocidad de muestreo de la señal 
% (interpolar por 7 y diezmar por 12 utilizando el filtro anterior)

% interpolar
xi0 = x';
xi0(K,1) = 0;
xi0 = xi0(:);
% filtrado
xi = conv(xi0, h);
xi = xi(Nfir/2+1:end-Nfir/2);
% diezmado
xid = xi(1:L:end);
fsid = fs*K/L;

% Cambiar el signo de las muestras impares para invertir el espectro

n = 0:length(xid)-1;
x_dec = xid .* ((-1).^n');

% Escuchar el resultado (con velocidad de muestreo 25725 Hz)

soundsc(x_dec, fsid)

% Aumentar la frecuencia de la señal a 44100 Hz. 
% Es el proceso simétrico al realizado en los pasos anteriores.

x_up = x_dec';
x_up(L,1) = 0;
x_up = x_up(:);

x_f = conv(x_up, h);
x_f = x_f(Nfir/2+1:end-Nfir/2);

x_rec = x_f(1:K:end);

soundsc(x_rec, fs)

% Dibuja el espectro de la señal original codificada, y de las señales que 
% vas generando en cada paso

figure

subplot(3,2,1)
plot(abs(fft(x)))
title('Original codificada')

subplot(3,2,2)
plot(abs(fft(x_int)))
title('Interpolada')

subplot(3,2,3)
plot(abs(fft(x_filt)))
title('Interpolada filtrada')

subplot(3,2,4)
plot(abs(fft(x_dec)))
title('Diezmada')

subplot(3,2,5)
plot(abs(fft(x_decoded)))
title('Descodificada (inversión espectro)')

subplot(3,2,6)
plot(abs(fft(x_rec)))
title('Final a 44100 Hz')

%% Uso de la función RESAMPLE de MATLAB
% Cambio de frecuencia de muestreo: 44100 Hz -> ~25.7 kHz
y_res = resample(x, 7, 12);
Fs_res = Fs * 7 / 12;

% Inversión del espectro cambiando el signo de las muestras impares
n = 0:length(y_res)-1;
y_res_dec = y_res .* ((-1).^n');

% Volver a la frecuencia de muestreo original (44100 Hz)
y_final = resample(y_res_dec, 12, 7);

% Escucha del resultado final
soundsc(y_final, Fs);
