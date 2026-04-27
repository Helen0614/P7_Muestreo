function y=mu255(x)
% funcion para la compresion con ley mu255
sign = -(x<0) + (x>=0);
y=(1/reallog(1+255))*reallog(1+255*abs(x)).*sign;