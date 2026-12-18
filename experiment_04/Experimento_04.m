clear all
clc
%% EXPERIMENTO 4

% Nome: Edilberto Elias Xavier Junior
% Turma: 02

%% Aproximação pela Half-Rule
% Sistema Original
K_original = 1;
L_original = 1 ;
T_original = 1;

disp(['Ganho do Processo Original: ', num2str(K_original)]);
disp(['Atraso do Processo Original: ', num2str(L_original)]);
disp(['Constante de Tempo Original: ', num2str(T_original)]);

num_original = 1;
den_original = conv(conv([1 1], [1 1]), conv([1 1], [1 1]));
G_original = tf(num_original, den_original, 'InputDelay', 1);
disp('Sistema Original G(s):')
display(G_original);

% Sistema Aproximado pela Half-Rule de 1° Ordem
K = K_original;
T = T_original*(1 + 1/2);
L = L_original + T_original/2 + 2*T_original + 0.01/2;

disp(['Ganho do Processo Aproximado: ', num2str(K)]);
disp(['Atraso do Processo Aproximado: ', num2str(L)]);
disp(['Constante de Tempo do Processo Aproximado: ', num2str(T)]);

num_aprox = K;
den_aprox = [T 1];
G_aprox = tf(num_aprox, den_aprox, 'InputDelay', L);
disp('Sistema Aproximado G_{aprox}(s):');
display(G_aprox);

% Respostas ao Degrau
[y1, t1] = step(G_original);
[y2, t2] = step(G_aprox);

figure(1);
plot(t1, y1, t2, y2, 'LineWidth', 1.5)
grid on;
title('Comparação da Resposta ao Degrau');
xlabel('Tempo (s)');
ylabel('Amplitude');
legend('Original', 'Aproximado (Half-Rule de 1° Ordem)');

%% MÉTODO DE COHEN-COON
%PI
Kp_1 = (T/(K*L))* (0.9 + (L/(12*T)));
Ti_1 = (L*(30*T + 3*L)) / (9*T + 20*L);
Td_1 = 0;

Kp = Kp_1;
Ti = 1/Ti_1;
Td = Td_1;

disp('Para o método Cohen-Coon:');
disp('Controlador PI:');
disp(['O ganho Kp = ' num2str(Kp)]);
disp(['O ganho Ki = ' num2str(Kp*Ti)]);

open('Experimento_04_Simulink_part1.slx');
out = sim('Experimento_04_Simulink_part1.slx');

t_PI_CC = out.simout.time;
y_PI_CC = out.simout.signals.values;

t = t_PI_CC;
y = y_PI_CC;

% Valor final (Regime Permanente)
v_f = y(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y(end) - (y(end) - min(y))*0.1;
idx = find(y >= y_90, 1);
t_s = t(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y(end) - min(y));
idx = find(abs(y - y(end)) <= tolerance, 1);
t_r = t(idx);

% Overshoot;
over = max(y) - y(end);

disp(['Valor Final: ', num2str(v_f)]);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s']);
disp(['Overshoot: ', num2str(over)]);

%PID
Kp_1 = (T/(K*L))* (4/3 + (L/(4*T)));
Ti_1 = (L*(32*T+6*L)) / (13*T+8*L);
Td_1 = (4*L*T)/(11*T+2*L);

Kp = Kp_1;
Ti = 1/Ti_1;
Td = Td_1;

disp('Controlador PID:')
disp(['O ganho Kp = ' num2str(Kp)]);
disp(['O ganho Ki = ' num2str(Kp*Ti)]);
disp(['O ganho Kd = ' num2str(Kp*Td)]);

out = sim('Experimento_04_Simulink_part1.slx');

t_PID_CC = out.simout.time;
y_PID_CC = out.simout.signals.values;

t = t_PID_CC;
y = y_PID_CC;

% Valor final (Regime Permanente)
v_f = y(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y(end) - (y(end) - min(y))*0.1;
idx = find(y >= y_90, 1);
t_s = t(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y(end) - min(y));
idx = find(abs(y - y(end)) <= tolerance, 1);
t_r = t(idx);

% Overshoot;
over = max(y) - y(end);

disp(['Valor Final: ', num2str(v_f)]);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s']);
disp(['Overshoot: ', num2str(over)]);

figure(2)
plot(t_PI_CC, y_PI_CC, t_PID_CC,  y_PID_CC, 'LineWidth', 1.5)
legend('Controlador PI', 'Controlador PID')
title('Método COHEN-COON')
grid on
xlabel('t[s]')
ylabel('Amplitude')

%% MÉTODO DE ZIEGLER-NICHOLS
syms Kcr Tcr s real;

% Aproximação de Padé de primeira ordem
Pade = L*(12 - 6*s + s^2) / (12 + 6*s + s^2);

% Função de transferência com atraso aproximado
G = Pade*(K/(T*s + 1));

% Função de transferência em malha fechada (FTMF)
FTMF = simplify((Kcr * G) / (1 + Kcr * G));

[~, FTMF_den] = numden(FTMF);

% Coeficientes do denominador da FTMF
P = coeffs(FTMF_den, s, 'All');  % vetor simbólico
n = length(P);  % grau do polinômio + 1

% Linha 1 e 2 da Tabela de Routh (alternando os coeficientes)
R1 = P(1:2:end);
R2 = P(2:2:end);

% Preencher com zeros pra igualar tamanho
max_len = max(length(R1), length(R2));
R1(end+1:max_len) = 0;
R2(end+1:max_len) = 0;

% Linha 3 da Tabela de Routh
R3 = sym(zeros(1, max_len));
for k = 1:max_len-1
    R3(k) = simplify((R1(1)*R2(k+1) - R2(1)*R1(k+1)) / R2(1));
end

% Determinar Kcr: ponto onde R4_1 = 0
Kcr_values = eval(solve(R3(1) >= 0, Kcr));
Kcr_positive = Kcr_values(Kcr_values > 0);
Kcr_critical = min(Kcr_positive);

% Substituir Kcr na equação característica
Eq_caract = subs(FTMF_den, Kcr, Kcr_critical);
Eq_s = subs(Eq_caract, s, 1i * (2 * pi / Tcr));
Eq_real = real(Eq_s);

% Resolver para Tcr (positivo)
Tcr_values = eval(solve(Eq_real == 0, Tcr));
Tcr_positive = Tcr_values(Tcr_values > 0);
Tcr_critico = min(Tcr_positive);

%PI
Kp_2 = Kcr_critical/2.2;
Ti_2 = Tcr_critico/1.2;
Td_2 = 0;

Kp = Kp_2;
Ti = 1/Ti_2;
Td = Td_2;

disp('Para o método Ziegler-Nichols:');
disp('Controlador PI:');
disp(['O ganho Kp = ' num2str(Kp)]);
disp(['O ganho Ki = ' num2str(Kp*Ti)]);

open('Experimento_04_Simulink_part1.slx');
out = sim('Experimento_04_Simulink_part1.slx');

t_PI_ZN = out.simout.time;
y_PI_ZN = out.simout.signals.values;

t = t_PI_ZN;
y = y_PI_ZN;

% Valor final (Regime Permanente)
v_f = y(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y(end) - (y(end) - min(y))*0.1;
idx = find(y >= y_90, 1);
t_s = t(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y(end) - min(y));
idx = find(abs(y - y(end)) <= tolerance, 1);
t_r = t(idx);

% Overshoot;
over = max(y) - y(end);

disp(['Valor Final: ', num2str(v_f)]);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s']);
disp(['Overshoot: ', num2str(over)]);

%PID
Kp_2 = Kcr_critical/1.7;
Ti_2 = Tcr_critico/2;
Td_2 = Tcr_critico/8;

Kp = Kp_2;
Ti = 1/Ti_2;
Td = Td_2;

disp('Controlador PID:');
disp(['O ganho Kp = ' num2str(Kp)]);
disp(['O ganho Ki = ' num2str(Kp*Ti)]);
disp(['O ganho Kd = ' num2str(Kp*Td)]);

out = sim('Experimento_04_Simulink_part1.slx');

t_PID_ZN = out.simout.time;
y_PID_ZN = out.simout.signals.values;

t = t_PID_ZN;
y = y_PID_ZN;

% Valor final (Regime Permanente)
v_f = y(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y(end) - (y(end) - min(y))*0.1;
idx = find(y >= y_90, 1);
t_s = t(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y(end) - min(y));
idx = find(abs(y - y(end)) <= tolerance, 1);
t_r = t(idx);

% Overshoot;
over = max(y) - y(end);

disp(['Valor Final: ', num2str(v_f)]);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s']);
disp(['Overshoot: ', num2str(over)]);

figure(3)
plot(t_PI_ZN, y_PI_ZN, t_PID_ZN,  y_PID_ZN, 'LineWidth', 1.5)
legend('Controlador PI', 'Controlador PID')
title('Método ZIEGLER-NICHOLS')
grid on
xlabel('t[s]')
ylabel('Amplitude')

%% MÉTODO DE SIMC
%tc=theta
t_1= T;
theta= L;
t_c = theta;

Kp_3= (1/K)*(t_1/(t_c + theta));
Ti_3= min(t_1, 4*(t_c + theta));
Td_3= 0;

Kp = Kp_3;
Ti = 1/Ti_3;
Td = Td_3;

disp('Para o método de SIMC:')
disp(['Controlador PI, ',char(964),'c = ', char(952),':'])
disp(['O ganho Kp = ' num2str(Kp)]);
disp(['O ganho Ki = ' num2str(Kp*Ti)]);

open('Experimento_04_Simulink_part1.slx');
out = sim('Experimento_04_Simulink_part1.slx');

t_PI_SI_1 = out.simout.time;
y_PI_SI_1 = out.simout.signals.values;

t = t_PI_SI_1;
y = y_PI_SI_1;

% Valor final (Regime Permanente)
v_f = y(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y(end) - (y(end) - min(y))*0.1;
idx = find(y >= y_90, 1);
t_s = t(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y(end) - min(y));
idx = find(abs(y - y(end)) <= tolerance, 1);
t_r = t(idx);

% Overshoot;
over = max(y) - y(end);

disp(['Valor Final: ', num2str(v_f)]);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s']);
disp(['Overshoot: ', num2str(over)]);

%tc = 5*Theta
t_1= T;
theta = L;
t_c = 5*theta;

Kp_3 = (1/K)*(t_1/(t_c + theta));
Ti_3 = min(t_1, 4*(t_c+theta));
Td_3= 0;

Kp = Kp_3;
Ti = 1/Ti_3;
Td = Td_3;

disp(['Controlador PI, ',char(964),'c = 5*', char(952),':'])
disp(['O ganho Kp = ' num2str(Kp)]);
disp(['O ganho Ki = ' num2str(Kp*Ti)]);

out = sim('Experimento_04_Simulink_part1.slx');

t_PI_SI_5 = out.simout.time;
y_PI_SI_5 = out.simout.signals.values;

t = t_PI_SI_5;
y = y_PI_SI_5;

% Valor final (Regime Permanente)
v_f = y(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y(end) - (y(end) - min(y))*0.1;
idx = find(y >= y_90, 1);
t_s = t(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y(end) - min(y));
idx = find(abs(y - y(end)) <= tolerance, 1);
t_r = t(idx);

% Overshoot;
over = max(y) - y(end);

disp(['Valor Final: ', num2str(v_f)]);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s']);
disp(['Overshoot: ', num2str(over)]);

figure(4)
plot(t_PI_SI_1, y_PI_SI_1, t_PI_SI_5,  y_PI_SI_5, 'LineWidth', 1.5)
legend('\tau_c = \theta', '\tau_c = 5*\theta')
title('Método SIMC')
grid
xlabel('t[s]')
ylabel('Amplitude')

%% Comparação dos Métodos
figure(5)
plot(t_PI_CC, y_PI_CC,...
     t_PID_CC, y_PID_CC,...
     t_PI_ZN, y_PI_ZN,...
     t_PID_ZN,  y_PID_ZN,...
     t_PI_SI_1, y_PI_SI_1,...
     t_PI_SI_5,  y_PI_SI_5, 'LineWidth', 1.5)
legend('CC - PI', 'CC - PID', ...
       'ZN - PI', 'ZN - PID', ...
       'SI - \tau_c = \theta', 'SI - \tau_c = 5*\theta')
title('Comparação dos Métodos')
grid on
xlabel('t[s]')
ylabel('Amplitude')


%% Parametros
V = 283.168e-3;
Vj = 28.319e-3;
pc_p = 2.165e3;
pc_pj = 2.165e3;
UA = 3.065;
RefT = 53.67;

Fs = 4.720e-4;
Fjs = 7.079e-4;
Tis = 10;
Tjis = 93.33;
Tjs = 65.56;
Ts = 51.67;

dFj = 0;
dF = 0;
dTi = 0;
dTij = 0;

%% STH - PI - COHEN-COON vs SIMC
%DADOS/PARÂMETROS OBTIDOS NO EXPERIMENTO 03 (G0=K)
K= 18618.04;
T= 306.833;
L= 16.95;

t_1= T;
theta= L;
t_c = theta;

Kp_1 = (T/(K*L))* (0.9 + (L/(12*T)));
Ti_1 = (L*((30*T)+(3*L))) / ((9*T)+(20*L));
Td_1 = 0;

Kp = Kp_1;
Ti = 1/Ti_1;
Td = Td_1;

open('Experimento_04_Simulink.slx');
out = sim('Experimento_04_Simulink.slx');

t_CC = out.simout.time;
y_STH_CC = out.simout.signals.values;

t = t_CC;
y = y_STH_CC;

% Valor final (Regime Permanente)
v_f = y(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y(end) - (y(end) - min(y))*0.1;
idx = find(y >= y_90, 1);
t_s = t(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y(end) - min(y));
idx = find(abs(y - y(end)) <= tolerance, 1);
t_r = t(idx);

% Overshoot;
over = max(y) - y(end);
disp('Para o método Cohen-Coon usando um PI:')
disp(['O ganho Kp = ' num2str(Kp)]);
disp(['O ganho Ki = ' num2str(Kp*Ti)]);
disp(['Valor Final: ', num2str(v_f)]);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s']);
disp(['Overshoot: ', num2str(over)]);

Kp_3= (1/K)*(t_1/(t_c + theta));
Ti_3= min(t_1, 4*(t_c+theta));
Td_3= 0;

Kp = Kp_3;
Ti = 1/Ti_3;
Td = Td_3;

open('Experimento_04_Simulink.slx');
out = sim('Experimento_04_Simulink.slx');

t_SI = out.simout.time;
y_STH_SI = out.simout.signals.values;

t = t_SI;
y = y_STH_SI;

% Valor final (Regime Permanente)
v_f = y(end);

% Encontrar o tempo correspondente ao instante em que a resposta atinge 90%
y_90 = y(end) - (y(end) - min(y))*0.1;
idx = find(y >= y_90, 1);
t_s = t(idx);

% Encontrar o tempo correspondente ao instante em que a variação da resposta atinge 2%
tolerance = 0.02 * (y(end) - min(y));
idx = find(abs(y - y(end)) <= tolerance, 1);
t_r = t(idx);

% Overshoot;
over = max(y) - y(end);

disp('Para o método de SIMC usando um PI:')
disp(['O ganho Kp = ' num2str(Kp)]);
disp(['O ganho Ki = ' num2str(Kp*Ti)]);
disp(['Valor Final: ', num2str(v_f)]);
disp(['Tempo de subida: ', num2str(t_s), ' s']);
disp(['Tempo de acomodação: ', num2str(t_r), ' s']);
disp(['Overshoot: ', num2str(over)]);

figure(6)
plot(t_CC,y_STH_CC, t_SI, y_STH_SI, 'LineWidth',1.5)
legend('Método COHEN-COON', 'Método SIMC')
title('Comparação entre os métodos para STH')
grid on
xlabel('t[s]')
ylabel('T[°C]')
