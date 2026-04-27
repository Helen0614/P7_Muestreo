%% Enunciado
% Vamos a comprobar el efecto del aliasing al muestrear una señal analógica
% Como sabes, este problema se produce cuando se muestrea a una frecuencia 
% inferior al doble de la frecuencia máxima contenida en la señal.
% No vamos a utilizar una señal de sonido real porque no podemos evitar el 
% filtro antialiasing existente en la tarjeta de sonido del PC. 
% Lo que haremos será definir una señal analógica sencilla:
% Por ejemplo, si la muestreamos a 16384 Hz durante 0.5 segundos

fs = 16384;
t = 0:1/fs:0.5; N = length(t);
x16 = 0.5*cos(2000*pi*t) + 0.5*cos(10000*pi*t);

% y si dibujamos el espectro de la señal obtenida, 
% podemos apreciar que no ha habido "aliasing"

X16 = fft(x16);
f = (0:N-1)/N*fs;
figure, plot(f,abs(X16));

% para escuchar la señal hay que utilizar la frecuencia de muestreo.
soundsc(x16, fs);

%% Ejercicio
% Repite lo anterior, pero muestreando a 8192 Hz (se producirá aliasing). 
% Escúchala y compara el espectro en este caso con el de la señal anterior 
% sin aliasing. Muestra las gráficas de ambos espectros y compáralaos.

fs2 = 8192;
t2 = 0:1/fs2:0.5; N2 = length(t2);
x8 = 0.5*cos(2000*pi*t2) + 0.5*cos(10000*pi*t2);

X8 = fft(x8);
f2 = (0:N2-1)/N2*fs2;

figure;
subplot(2, 1, 1);
plot(f, abs(X16));
title('Espectro de la señal muestreada a 16384 Hz');
xlabel('Frecuencia (Hz)');
ylabel('Magnitud');

subplot(2, 1, 2);
plot(f2, abs(X8));
title('Espectro de la señal muestreada a 8192 Hz');
xlabel('Frecuencia (Hz)');
ylabel('Magnitud');

% Escuchar la señal muestreada a 8192 Hz
soundsc(x8, fs2);