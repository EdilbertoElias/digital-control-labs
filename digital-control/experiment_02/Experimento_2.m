clc;
%% Experimento 2

% Nome: Edilberto Elias Xavier Junior
% Turma: 02

V = 283.168e-3;
Vj = 28.319e-3;
pcp =2.165e3;
pcpj = 2.165e3;
UA = 3.065;
Fs = 4.72e-4;
Fjs = 7.079e-4;
Tis = 10;
Tjis = 93.33;
Tjs = 65.56;
Ts = 51.67;

dFj = 4.72e-5;
dF = 0;
dTi = 0;
dTji = 0;

%% Atividade 1

open("Atividade_1.slx");
A1 = sim("Atividade_1.slx");
t1 = A1.tout;
y1 = A1.infos.signals.values;

% Valor final (Regime Permanente)
v_f = y1(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y1(end) - (y1(end) - min(y1))*0.1;
idx = find(y1 >= y_90, 1);
t_s = t1(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y1(end) - min(y1));
idx = find(abs(y1 - y1(end)) <= tolerance, 1);
t_r = t1(idx);

% Encontrar o tempo correspondente ao instante em que a a resposta atinge
% atinge um valor maior que o valor final;
over = max(y1) - y1(end);
idx = find(abs(y1 - y1(end)) > 0, 1);
t_over = t1(idx);

disp(['Valor Final: ', num2str(v_f), ' °C']);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s'])
disp(['Tempo de overshoot: ', num2str(t_over), ' s'])

figure(1)
plot(t1, y1, 'LineWidth', 2)
grid
legend('Curva de Operação', 'Location','best')
title('Modelo de Operação')
xlabel('t[s]')
ylabel('T[°C]')
%% Atividade 2

A11 = -Fs/V - UA/(V*pcp);
A12 = UA/(V*pcp);
A21 = UA/(Vj*pcpj);
A22 = -Fjs/Vj - UA/(Vj*pcpj);

Bu1 = 0;
Bu2 = (Tjis - Tjs)/Vj;

Bd11 = (Tis - Ts)/V;
Bd12 = Fs/V;
Bd13 = 0;
Bd21 = 0;
Bd22 = 0;
Bd23 = Fjs/Vj;

A = [A11 A12; A21 A22];
Bu = [Bu1; Bu2];
Bd = [Bd11 Bd12 Bd13; Bd21 Bd22 Bd23];
B = [Bu Bd];
C = [1 0];
D = [0 0 0 0];
G = ss(A,B,C,D);

open("Atividade_2.slx");
A2 = sim("Atividade_2.slx");
t2 = A2.tout;
y2 = A2.infos.signals.values;

% Valor final (Regime Permanente)
v_f = y2(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y2(end) - (y2(end) - min(y2))*0.1;
idx = find(y2 >= y_90, 1);
t_s = t2(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y2(end) - min(y2));
idx = find(abs(y2 - y2(end)) <= tolerance, 1);
t_r = t2(idx);

% Encontrar o tempo correspondente ao instante em que a a resposta atinge
% atinge um valor maior que o valor final;
over = max(y2) - y2(end);
idx = find(abs(y2 - y2(end)) > 0, 1);
t_over = t2(idx);

disp(['Valor Final: ', num2str(v_f), ' °C']);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s'])
disp(['Tempo de overshoot: ', num2str(t_over), ' s'])

figure(2)
plot(t2, y2, 'LineWidth', 2)
grid
legend('Curva de Operação', 'Location','best')
title('Modelo de Operação')
xlabel('t[s]')
ylabel('T[°C]')
%% Atividade 3

[num1, den1] = ss2tf(A, B, C, D, 1);
[num2, den2] = ss2tf(A, B, C, D, 2);
[num3, den3] = ss2tf(A, B, C, D, 3);
[num4, den4] = ss2tf(A, B, C, D, 4);

open("Atividade_3.slx");
A3 = sim("Atividade_3.slx");
t3 = A3.tout;
y3 = A3.infos.signals.values;

% Valor final (Regime Permanente)
v_f = y3(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y3(end) - (y3(end) - min(y3))*0.1;
idx = find(y3 >= y_90, 1);
t_s = t3(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y3(end) - min(y3));
idx = find(abs(y3 - y3(end)) <= tolerance, 1);
t_r = t3(idx);

% Encontrar o tempo correspondente ao instante em que a a resposta atinge
% atinge um valor maior que o valor final;
over = max(y3) - y3(end);
idx = find(abs(y3 - y3(end)) > 0, 1);
t_over = t3(idx);

disp(['Valor Final: ', num2str(v_f), ' °C']);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s'])
disp(['Tempo de overshoot: ', num2str(t_over), ' s'])

figure(3)
plot(t3, y3, 'LineWidth', 2)
grid
legend('Curva de Operação', 'Location','best')
title('Modelo de Operação')
xlabel('t[s]')
ylabel('T[°C]')

%% Atividade 4

figure(4)
plot(t1,y1, t2, y2, t3, y3, 'LineWidth', 2)
grid
legend('Curva de Operação 1', 'Curva de Operação 2', 'Curva de Operação 3', 'Location','best')
title('Modelo de Operação')
xlabel('t[s]')
ylabel('T[°C]')
%% Atividade 5

% Se o valor de dFj aumentar, a entrada do sistema será mais intensa, levando a:

% Maior amplitude na resposta do sistema.
% Tempo de acomodação pode ser afetado.

dFj = 10*4.72e-5;

open("atividade_1.slx");
A1 = sim("atividade_1.slx");
t1 = A1.tout;
y1 = A1.infos.signals.values;

open("atividade_2.slx");
A2 = sim("atividade_2.slx");
t2 = A2.tout;
y2 = A2.infos.signals.values;

open("atividade_3.slx");
A3 = sim("atividade_3.slx");
t3 = A3.tout;
y3 = A3.infos.signals.values;

figure(5)
plot(t1,y1, t2, y2, t3, y3, 'LineWidth', 2)
grid
legend('Curva de Operação 1', 'Curva de Operação 2', 'Curva de Operação 3', 'Location','best')
title('Modelos de Operação')
xlabel('t[s]')
ylabel('T[°C]')
%% Atividade 6

ts50 = 50;
ts150 = 150;
ts300 = 300;

Gd50 = c2d(G, ts50, 'ZOH');
Gd150 = c2d(G, ts150, 'ZOH');
Gd300 = c2d(G, ts300, 'ZOH');

open("Atividade_6.slx");
A6 = sim("Atividade_6.slx");
t6 = A6.discreto.time;
y6 = A6.discreto.signals.values;

figure(5)
plot(t6, y6, 'LineWidth', 2)
grid
legend('Curva de Operação', 'Curva de Operação discretizada - 50s', 'Curva de Operação discretizada - 150s', 'Curva de Operação discretizada - 300s', 'Location','best')
title('Modelo de Operação com discretização')
xlabel('t[s]')
ylabel('T[°C]')

% Com h = 50s, a resposta discretizada é mais próxima da contínua.
% Com h = 150s e h = 300s, a precisão diminui e podem ocorrer variações indesejadas, como atraso na resposta ou imprecisões nos tempos característicos.