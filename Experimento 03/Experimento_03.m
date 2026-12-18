clc;
clear all;
%% Experimento 3

% Nome: Edilberto Elias Xavier Junior
% Turma: 02

% Parametros
V = 283.168e-3;
Vj = 28.319e-3;
pc_p = 2.165e3;
pc_pj = 2.165e3;
UA = 3.065;

Fs = 4.720e-4;
Fjs = 7.079e-4;
Tis=10;
Tjis = 93.33;
Tjs = 65.56;
Ts = 51.67;


%% G11
dFj = 4.72e-5;
dF = 0;
dTi = 0;
dTij = 0;

open('Experimento_03_SIMULINK.slx');
out = sim('Experimento_03_SIMULINK.slx');

t = out.simout.time;
y_STH = out.simout.signals.values;

h = dFj;
u = h*ones(size(t));
[G11, T11, L] = parametrosFOPTD(y_STH-y_STH(1),h,5);
Gid = tf(G11, [T11 1], 'iodelay', L);
yy = lsim(Gid, u,t);

disp(['Para G11, tem-se que: G0 = ', num2str(G11), ', T1 = ', num2str(T11), ', L = ', num2str(L)]);

figure(1)
plot(t, y_STH, '-', t, yy+y_STH(1), '--', 'LineWidth', 2)
grid
legend('Curva de Operação Simulink', 'Curva de Operação G11', 'Location','best')
title('Modelo de Operação')
xlabel('t[s]')
ylabel('T[°C]')

[erro] = erro_medio(y_STH, (yy+y_STH(1)));

disp(['Erro médio quadrático: ', num2str(erro)]);

%% G12
dFj = 0;
dF = 4.72e-5;
dTi = 0;
dTij = 0;

open('Experimento_03_SIMULINK.slx');
out = sim('Experimento_03_SIMULINK.slx');

t = out.simout.time;
y_STH = out.simout.signals.values;

h = dF;
u = h*ones(size(t));
[G12, T12, L] = parametrosFOPTD(y_STH-y_STH(1),h,5);
Gid = tf(G12, [T12 1], 'iodelay', L);
yy = lsim(Gid, u,t);

disp(['Para G12, tem-se que: G0 = ', num2str(G12), ', T1 = ', num2str(T12), ', L = ', num2str(L)]);

figure(2)
plot(t, y_STH, '-', t, yy+y_STH(1), '--', 'LineWidth', 2)
grid
legend('Curva de Operação Simulink', 'Curva de Operação G12', 'Location','best')
title('Modelo de Operação')
xlabel('t[s]')
ylabel('T[°C]')

[erro] = erro_medio(y_STH, (yy+y_STH(1)));

disp(['Erro médio quadrático: ', num2str(erro)]);

%% G13

dFj = 0;
dF = 0;
dTi = 1;
dTij = 0;

open('Experimento_03_SIMULINK.slx');
out = sim('Experimento_03_SIMULINK.slx');

t = out.simout.time;
y_STH = out.simout.signals.values;

h = dTi;
u = h*ones(size(t));
[G13, T13, L] = parametrosFOPTD(y_STH-y_STH(1),h,5);
Gid = tf(G13, [T13 1], 'iodelay', L);
yy = lsim(Gid, u,t);

disp(['Para G13, tem-se que: G0 = ', num2str(G13), ', T1 = ', num2str(T13), ', L = ', num2str(L)]);

figure(3)
plot(t, y_STH, '-', t, yy+y_STH(1), '--', 'LineWidth', 2)
grid
legend('Curva de Operação Simulink', 'Curva de Operação G13', 'Location','best')
title('Modelo de Operação')
xlabel('t[s]')
ylabel('T[°C]')

[erro] = erro_medio(y_STH, (yy+y_STH(1)));

disp(['Erro médio quadrático: ', num2str(erro)]);

%% G14

dFj = 0;
dF = 0;
dTi = 0;
dTij = 1;

open('Experimento_03_SIMULINK.slx');
out = sim('Experimento_03_SIMULINK.slx');

t = out.simout.time;
y_STH = out.simout.signals.values;

h = dTij;
u = h*ones(size(t));
[G14, T14, L] = parametrosFOPTD(y_STH-y_STH(1),h,5);
Gid = tf(G14, [T14 1], 'iodelay', L);
yy = lsim(Gid, u,t);

disp(['Para G14, tem-se que: G0 = ', num2str(G14), ', T1 = ', num2str(T14), ', L = ', num2str(L)]);

figure(4)
plot(t, y_STH, '-', t, yy+y_STH(1), '--', 'LineWidth', 2)
grid
legend('Curva de Operação Simulink', 'Curva de Operação G14', 'Location','best')
title('Modelo de Operação')
xlabel('t[s]')
ylabel('T[°C]')

[erro] = erro_medio(y_STH, (yy+y_STH(1)));

disp(['Erro médio quadrático: ', num2str(erro)]);