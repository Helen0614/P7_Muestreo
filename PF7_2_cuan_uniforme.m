%% Enunciado
% En este ejercicio se trata de comparar una misma señal de voz 
% cuantificada con diferente número de bits.

load("frase12.mat")
plot(frase12,'.');
axis([0 35000 -0.05 0.05]);

% Para reducir el nº de bits de la cuantificación por ejemplo a 
% 8 (-128:127) basta multiplicar por 128, eliminar los decimales 
% y volver a dividir por 128.

frase8 = round(frase12*128)/128;

%% Ejercicio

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

% Error absoluto
err10 = mean(abs(frase12 - frase10));
err8  = mean(abs(frase12 - frase8));
err4  = mean(abs(frase12 - frase4));

figure;
bar([err10 err8 err4]);
set(gca,'XTickLabel',{'10 bits','8 bits','4 bits'});
ylabel('Error absoluto medio');
title('Error temporal por cuantificación');

% Visualizar los espectros de magnitud de las cuatro señales.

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

% Calcula el error absoluto de los espectros de las tres señales 

errF10 = mean(abs(F12 - F10));
errF8  = mean(abs(F12 - F8));
errF4  = mean(abs(F12 - F4));

figure;
bar([errF10 errF8 errF4]);
set(gca,'XTickLabel',{'10 bits','8 bits','4 bits'});
ylabel('Error absoluto medio espectral');
title('Error espectral por cuantificación');
