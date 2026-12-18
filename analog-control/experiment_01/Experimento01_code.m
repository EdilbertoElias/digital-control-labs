clc
clear all

%constantes do circuito
R = 280;
L = 100e-3;
C = 0.4e-6;

%numerador e denominador da função de tranferencia
num = [0 0 1/(L*C)];
den = [1 R/L 1/(L*C)];

%função de tranferência
H = tf(num,den)

%polos da função de tranferência
Polos = roots(den)

%plot da função de tranferência
step(H)

