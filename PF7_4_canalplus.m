%% Enunciado
% Vamos a ver un ejemplo sencillo de cambio de frecuencia de muestreo sobre 
% la señal melodía.wav. Para ello, podéis analizar el código que tenéis en 
% el fichero EjemploRemuestreo.m. En dicho ejemplo podéis ver cómo realizar 
% una interpolación de 3 (K) y un diezmado de 2 (L) utilizando un 
% filtro FIR de orden 50 (Nfir).

% La codificación y descodificación del sonido que utilizaba Canal+ se 
% puede realizar mediante un procedimiento muy sencillo que consiste en 
% muestrear la señal de audio a 25.6 KHz, 
% y cambiar el signo de las muestras impares.

% El resultado de esta operación se puede analizar en el dominio de la 
% frecuencia aprovechando la propiedad de desplazamiento frecuencial 
% de la DTFT:

% Puede verse que esta operación causa un desplazamiento de 0.5 hacia la 
% derecha en el espectro, lo que equivale a la inversión del espectro de 
% la señal original en el rango [0 12.8] kHz.

% Fijaros que esta operación sirve tanto 
% para codificar como para descodificar.

%% Ejercicio
% Vamos a tratar de comprobar que esto es así y vamos descodificar una 
% señal digitalizada cplus44.wav. Si la señal estuviera digitalizada a 
% 25.6 KHz sería sencillísimo, pero se ha grabado con un PC a 44100 Hz
% directamente de la señal analógica de un televisor. El objetivo de este 
% ejercicio no es obtener el mejor descodificador, sino comprobar la 
% inversión del espectro y aprender a realizar 
% cambios en la velocidad de muestreo.

% El ejercicio que se propone consiste en escribir un programa MATLAB 
% (PF7_4_canalplus.m) que modifique la velocidad de muestreo de la señal 
% del fichero cplus44.wav aproximándola lo más posible a 25.6kHz y luego 
% invierta el espectro cambiando de signo las muestras impares. La relación 
% entre las dos frecuencias no es entera y debemos aproximarla por el 
% cociente de dos enteros. Una posibilidad razonable sería usar la 
% relación 7/12 (7/12 * 44100=25725). 
% Es decir, interpolar por 7 (K) y diezmar por 12 (L).

% Las tareas que debería realizar el programa serían:
% 1. Leer del fichero cplus44.wav el sonido a descodificar y escucharlo. 
% Dibujar la señal en el tiempo y el espectro de la misma.

[x, fs] = audioread('cplus44.wav');
nx = length(x);

soundsc(x, fs)

figure
plot((0:nx-1)*fs/nx, abs(fft(x)))
title('Espectro señal original codificada')

figure
plot((0:nx-1)/fs, x)
title('Señal original codificada (tiempo)')

% 2. Diseñar un filtro IIR paso bajo con frecuencia de 
% corte 1/12 -> min(0.5/7,0.5/12)*2

K = 7;
L = 12;
Nfir = 50;

h = K * fir1(Nfir, 0.5*2/max(K,L));

% 3. Cambiar la velocidad de muestreo de la señal 
% (interpolar por 7 y diezmar por 12 utilizando el filtro anterior). 
% Cuidado, hay que compensar el desplazamiento que introduce 
% el filtro fir1 (mitad del orden).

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

% 4. Cambiar el signo de las muestras impares para invertir el espectro.

n = 0:length(xid)-1;
x_dec = xid .* ((-1).^n');

% 5. Escuchar el resultado (con velocidad de muestreo 25725 Hz).

soundsc(x_dec, fsid)

% 6. Aumentar la frecuencia de la señal a 44100 Hz. 
% Es el proceso simétrico al realizado en los pasos anteriores.

x_up = x_dec';
x_up(L,1) = 0;
x_up = x_up(:);

x_f = conv(x_up, h);
x_f = x_f(Nfir/2+1:end-Nfir/2);

x_rec = x_f(1:K:end);

soundsc(x_rec, fs)

% Dibuja el espectro de la señal original codificada, y de las señales que 
% vas generando en cada paso: señal interpolada, interpolada filtrada, 
% diezmada, descodificada (al cambiar de signo) 
% y la señal final descodificada a 44100Hz.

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

% Finalmente, podéis ver todas las posibilidades 
% que proporciona la función resample de Matlab.

%% Uso de la función RESAMPLE de MATLAB
% En esta parte se muestra cómo realizar el cambio de frecuencia de muestreo
% utilizando la función resample, que simplifica el proceso de interpolación,
% filtrado antialias y diezmado en una única llamada.
% El objetivo es aproximar la frecuencia de muestreo original (44100 Hz)
% a la utilizada por Canal+ (~25.6 kHz) usando la relación 7/12, invertir
% el espectro cambiando el signo de las muestras impares y volver finalmente
% a 44100 Hz.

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
