%% Exercicio 01
num = [1, 5];
den = [1, 4.5, 7, 4.5, 1];

G = tf(num, den, 'iodelay',1)

%% Exercicio 02
ZPK = zpk(G)

%% Exercicio 03
%Os sistemas se tornam intáveis quando o valor de s assume os valores dos
%polos da função tranferência
pole(G)

%% Exercicio 04
figure
step(G), grid
stepinfo(G)

%% Exercicio 05
C = pid(0.25,0.04,0.4)

%% Exercicio 06
L = G*C

%% Exercicio 07
figure
rlocus(pade(G)), grid

figure
bode(G), grid

figure
nyquist(G), grid

%% Exercicio 08
margin(L)

%% Exercicio 09
Ts = 1;
u = [0; ones(100,1); zeros(100,1)];
t = (0:Ts:200);

y = lsim(G,u,t);

figure
plot(t,y, t,u), grid

%% Exercicio 10
T = feedback(L, 1);

figure
step(T), grid

%% Exercicio 11
open('exp01.slx')
sim('exp01.slx')

%% Exercicio 12
open('exp01.slx')

%% Exercicio 13
out = sim('exp01.slx');
y = out.dadosSimulink.signals.values;
t = out.dadosSimulink.time;

figure
plot(t,y), grid