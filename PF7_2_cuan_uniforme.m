%% Enunciado
% En este ejercicio se trata de comparar una misma señal de voz 
% cuantificada con diferente número de bits.
% En el directorio de trabajo se encuentra el fichero frase12.mat que 
% contiene una señal de voz muestreada a 16384 Hz y cuantificada con 
% 12 bits Puedes cargarla mediante load('frase12.mat').

load("frase12.mat")

% Aunque los valores de la señal se han cuantificado con 12 bits en 
% complemento a 2 (–2048:2047), en MATLAB se almacenan como números en 
% punto flotante y escalados al intervalo (-1:1). En realidad, sólo pueden 
% tomar 4096 valores diferentes uniformemente espaciados. 
% Puedes comprobarlo ejecutando:

plot(frase12,'.');

% y luego

axis([0 35000 -0.05 0.05]); % o bien hacer un zoom directamente.

% Para reducir el nº de bits de la cuantificación por ejemplo a 
% 8 (-128:127) basta multiplicar por 128, eliminar los decimales 
% y volver a dividir por 128.

frase8 = round(frase12*128)/128;

%% Ejercicio
% Pasos a realizar:
% • Calcula a partir de la señal contenida en frase12, otras 3 señales que 
% utilicen 10, 8 y 4 bits respectivamente en la cuantificación. 
% Visualiza las tres señales generadas y la original de 12 bits en el 
% dominio temporal aplicando el zoom utilizado en el ejemplo anterior 
% (-0.05 – 0.05) para ver las diferencias. Comentar los resultados.

frase10 = round(frase12 * 512) / 512; % Cuantificación a 10 bits
frase4 = round(frase12 * 8) / 8;       % Cuantificación a 4 bits

% Visualiza las cuatro señales en el dominio temporal
figure;
hold on;
plot(frase12(300:400), 'b.'); % Original 12 bits
plot(frase10(300:400), 'g.'); % Cuantificación a 10 bits
plot(frase8(300:400), 'r.');   % Cuantificación a 8 bits
plot(frase4(300:400), 'k.');   % Cuantificación a 4 bits
axis([0 100 -0.015 0.015]); 
hold off;
legend('12 bits', '10 bits', '8 bits', '4 bits');

% • Escúchalas y trata de percibir las diferencias. ¿Suenan igual? 
% Visualiza el segmento comprendido entre 300 y 400 muestras de las cuatro 
% señales en una misma figura (hold on) con diferentes símbolos para ver la 
% diferencia de precisión de cada opción. Utiliza una extensión para el eje 
% vertical de 0.015 y 0.015 con la opción axis. 
% Explicar lo que se ve en la figura.

% Escuchar las señales
soundsc(frase12,16384); pause(2);
soundsc(frase10,16384); pause(2);
soundsc(frase8,16384);  pause(2);
soundsc(frase4,16384);

% Visualizar entre 300 y 400 muestraas
figure;
hold on;
plot(frase12(300:400),'b.');
plot(frase10(300:400),'g^');
plot(frase8(300:400),'ro');
plot(frase4(300:400),'ks');
axis([0 100 -0.015 0.015]);
legend('12 bits','10 bits','8 bits','4 bits');
hold off;

% • Calcula el error absoluto de las tres señales (10, 8 y 4 bits) respecto 
% de la señal original en el tiempo.
% Genera un gráfico de barras ( bar(…) ) con los tres errores.

% Error absoluto
err10 = mean(abs(frase12 - frase10));
err8  = mean(abs(frase12 - frase8));
err4  = mean(abs(frase12 - frase4));

figure;
bar([err10 err8 err4]);
set(gca,'XTickLabel',{'10 bits','8 bits','4 bits'});
ylabel('Error absoluto medio');
title('Error temporal por cuantificación');

% • Visualiza en una figura con 4 subplots (subplot(2,2,1-4)), los 
% espectros de magnitud de las cuatro señales.

N = length(frase12);
f = (0:N-1)*(16384/N);

F12 = abs(fft(frase12));
F10 = abs(fft(frase10));
F8  = abs(fft(frase8));
F4  = abs(fft(frase4));

figure;
subplot(2,2,1); plot(f,F12); title('12 bits'); xlim([0 8000]);
subplot(2,2,2); plot(f,F10); title('10 bits'); xlim([0 8000]);
subplot(2,2,3); plot(f,F8);  title('8 bits');  xlim([0 8000]);
subplot(2,2,4); plot(f,F4);  title('4 bits');  xlim([0 8000]);

% • Calcula el error absoluto de los espectros de las tres señales 
% (10, 8 y 4 bits) respecto de la señal original. 
% Genera un gráfico de barras ( bar(…) ) con los tres errores.

errF10 = mean(abs(F12 - F10));
errF8  = mean(abs(F12 - F8));
errF4  = mean(abs(F12 - F4));

figure;
bar([errF10 errF8 errF4]);
set(gca,'XTickLabel',{'10 bits','8 bits','4 bits'});
ylabel('Error absoluto medio espectral');
title('Error espectral por cuantificación');
