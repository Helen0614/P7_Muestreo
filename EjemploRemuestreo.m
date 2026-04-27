%%%% EjemploRemuestreo.m
clear all, close all, clc;
K = 3;  % factor de interpolado
L = 2;  % factor de diezmado
Nfir = 50;   % orden del filtro FIR (par)
%% carga señal de sonido
[x, fs] = audioread('melodia.wav');
nx = length(x);
% dibujar espectro
figure, plot((0:nx-1)*fs/nx, abs(fft(x)))
% dibujar señal
h_fig = figure;
plot((0:nx-1)/fs, x,  '-s')
hold on
%% Diseño filtro FIR de orden Nfir
h = K*fir1(Nfir, 0.5*2/max(K, L));  % K*fir1 para no perder energía al introducir ceros en la senal
%% paso 1 de la interpolación - Intercalar ceros
xi0 = x';
xi0(K, 1) = 0;
xi0 = xi0(:);
% dibujar espectro
figure, plot((0:nx*K-1)*(fs*K)/(nx*K), abs(fft(xi0)))  %fs*K es la nueva frecuencia de muestreo
% dibujar señal
figure(h_fig)
plot((0:nx*K-1)/(fs*K), xi0, 'g*')
%% paso 2 de la interpolación - Filtrar
xi = conv(xi0, h);
% compensar el efecto del desplazamiento del filtro
xi = xi(Nfir/2+1:end-Nfir/2);   % se eliminan las primeras muestras y las ultimas por efecto del filtro (orden/2)
% dibujar espectro
figure, plot((0:nx*K-1)*(fs*K)/(nx*K), abs(fft(xi)))
% dibujar señal
figure(h_fig)
plot((0:nx*K-1)/(fs*K), xi, 'ro')
%% diezmado
xid = xi(1:L:end);
nxid = length(xid);
% dibujar espectro
figure, plot((0:nxid-1)*(fs*K/L)/(nxid), abs(fft(xid)))  % fs*K/L nueva frecuencia de muestreo
% dibujar señal
figure(h_fig)
plot((0:nxid-1)/(fs*K/L), xid, 'kv')
legend ('original', 'interpolado-0', 'interpolado','diezmado');
%axis([0 8 -1.5 1.5]); 
axis([2.021 2.0225 -1.5 1.5]); 

