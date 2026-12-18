clc
clear all

%constantes do circuito
R = 280;
L = 100e-3;
C = 0.4e-6;

%parametros de euler
h = 1e-6;
ti = 0;
tf = 5e-3;
vi = 1;
i = 0;
vc = 0;
n = 0;

while ti < tf
    i = (1 - R*h/L)*i + (h/L)*(vi - vc);
    vc = vc + h*i/C;

    ti = ti + h;
    n = n + 1;
    
    %variéveis para plotar a função de transferência
    Ts(n) = ti;
    is(n) = i;
    vcs(n) = vc;

end

%plot da função de transferência 
plot(Ts,vcs)