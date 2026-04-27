%% Enunciado
% Otra posibilidad a la hora de cuantificar es realizar una transformación 
% no lineal que permita conseguir más resolución en los rangos en los que 
% hay más información de las señales. Un ejemplo es la transformación 
% mediante la ley µ255. 
% Una posible implementación en Matlab de la transformación es:

x = -1:0.1:1;
sign = -(x<0) + (x>=0);
yy = reallog(1+255*abs(x)).*sign;
yyy = ((1/log(1+255)) * reallog(1+255*abs(x))).*sign;
figure,
subplot(1,2,1), plot (x,yy);
title('Transformacion mu255 sin normalizar'),xlabel('x');
subplot(1,2,2), plot (x,yyy); % normalizado
title('Transformacion mu255 normalizada'),xlabel('x');

%% Ejercicio
% En este ejercicio se trata de comprobar la bondad de la cuantificación no 
% lineal utilizando la ley µ255. Para ello dispones en el directorio de 
% trabajo de la función mu255(x) que permite transformar una señal según
% este estándar antes de cuantificar uniformemente, 
% y su inversa mu255inv(x):

load('frase12.mat');
figure, plot(frase12,'.'); title('frase12'),xlabel('muestras');
axis([0 35000 -1 1]);

frase = mu255(frase12);
figure, plot(frase,'.'); title('frase12 - transformada con mu255'),xlabel('muestras');
axis([0 35000 -1 1]);

frase04cuan = round(frase*8)/8; %2^4 / 2 = 8 –> 4 bits

% Para comprobar el efecto de esta cuantificación realiza lo siguiente:
% • Aplica la función mu255 a la señal frase12. Visualiza el resultado.

frase_mu = mu255(frase12);

figure;
plot(frase_mu,'.');
title('frase12 transformada con mu255');
axis([0 35000 -1 1]);

% • A continuación, cuantifica a 4 bits la señal original 
% (cuantificación uniforme) y la señal cuantificada mediante mu255 
% (cuantificación no uniforme) y visualiza el resultado. 
% Compara las señales con cuantificación uniforme y no uniforme, verás que 
% el efecto de la ley mu es ampliar el detalle de las amplitudes bajas.

% Cuantificación uniforme 4 bits
frase4_uniforme = round(frase12*8)/8;

% Cuantificación no uniforme 4 bits (ya transformada con mu255)
frase4_mu = round(frase_mu*8)/8;

figure;
subplot(2,1,1)
plot(frase4_uniforme,'.')
title('Cuantificación uniforme 4 bits')
axis([0 35000 -1 1])

subplot(2,1,2)
plot(frase4_mu,'.')
title('Cuantificación no uniforme (mu255) 4 bits')
axis([0 35000 -1 1])

% • Ahora aplica la función inversa a la señal cuantificada no 
% uniformemente y escúchala, comparándola con la original y con la obtenida 
% con cuantificación uniforme de 4 bits. Compara resultados.

frase4_mu_inv = mu255inv(frase4_mu);

soundsc(frase12,16384); pause(2)
soundsc(frase4_uniforme,16384); pause(2)
soundsc(frase4_mu_inv,16384)
