function  x=mu255inv(y)
% funcion para la ley mu255 inversa
sign = -(y<0) + (y>=0);
x=((exp(abs(y)*reallog(1+255))-1)/255).*sign;