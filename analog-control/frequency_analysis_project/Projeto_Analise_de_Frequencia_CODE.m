%PROJETO PARA DIMENSIONAR UM COMPENSADOR POR AVANÇO DE FASE
%EDILEBRTO ELIAS XAXIER JUNIOR

clc;
clear;

% Código Base

syms s

Jm= 1.5;
Ra= 60e-3;
La= 1.8e-3;
Ke= 0.8;
Fm= 0.01;
oe= 1;
Ka= (Ke*oe)/(Ke^2*oe^2 + Ra*Fm);
Km= (Ra) / (Ke^2*oe^2 + Ra*Fm); 
Ta= La/Ra;
Tm= Jm/Fm;
Den= (1/(Ta*Tm))+((Ke^2*oe^2)/ (La*Jm));
Kv= (Ke*oe)/ (Den*Jm*La);
Kc= 1/(Den*Jm*La);

A = [-Ra/La -Ke*oe/La;Ke*oe/Jm -Fm/Jm];
B = [1/La 0;0 -1/Jm];
C = eye(size(A));
D = zeros(size(A));
sys = ss(A,B,C,D);

[b,a] = ss2tf(A,B,C,D,1);
num11 = b(1,:);
den11= a;
num21 = b(2,:);
den21 = a;

[b,a] = ss2tf(A,B,C,D,2);
num12 = b(1,:);
den12= a;
num22 = b(2,:);
den22 = a;

%Funções de Transferência

TF1_tf = tf(num11,den11)
[MG1, MF1, WMG1, WMF1] = margin(TF1_tf)
TF2_tf = tf(num12,den12)
[MG2, MF2, WMG2, WMF2] = margin(TF2_tf)
TF3_tf = tf(num21,den21)
[MG3, MF3, WMG3, WMF3] = margin(TF3_tf)
TF4_tf = tf(num22,den22)
[MG4, MF4, WMG4, WMF4] = margin(TF4_tf)

TF1 = poly2sym(TF1_tf.Numerator{1},s) / poly2sym(TF1_tf.Denominator{1},s);
TF2 = poly2sym(TF2_tf.Numerator{1},s) / poly2sym(TF2_tf.Denominator{1},s);
TF3 = poly2sym(TF3_tf.Numerator{1},s) / poly2sym(TF3_tf.Denominator{1},s);
TF4 = poly2sym(TF4_tf.Numerator{1},s) / poly2sym(TF4_tf.Denominator{1},s);

%Diagramas de BODE

figure(1)
bode(TF1_tf)
margin(TF1_tf)
grid on

figure(2)
bode(TF2_tf)
margin(TF2_tf)
grid on

figure(3)
bode(TF3_tf)
margin(TF3_tf)
grid on

figure(4)
bode(TF4_tf)
margin(TF4_tf)
grid on

%Erros em Regime Permanente

%FT11
Kp1 = double(limit(TF1, s, 0));
Kv1 = double(limit((s*TF1), s, 0));
Ka1 = double(limit(((s^2)*TF1), s, 0));
ess1 = 1/(1 + Kp1);

%FT12
Kp2 = double(limit(TF2, s, 0));
Kv2 = double(limit((s*TF2), s, 0));
Ka2 = double(limit(((s^2)*TF2), s, 0));
ess2 = 1/(1 + Kp2);

%FT21
Kp3 = double(limit(TF3, s, 0));
Kv3 = double(limit((s*TF3), s, 0));
Ka3 = double(limit(((s^2)*TF3), s, 0));

ess3 = 1/(1 + Kp3);

%FT22
Kp4 = double(limit(TF4, s, 0));
Kv4 = double(limit((s*TF4), s, 0));
Ka4 = double(limit(((s^2)*TF4), s, 0));
ess4 = 1/(1 + Kp4);

%Ganho de baixas frequencias

%FT11
G1 = Kp1

%FT12
G2 = Kp2

%FT21
G3 = Kp3

%FT22
G4 = Kp4

%Compensador

%Erro Regime Permanente
ess_new = 0.05;

Kp = (1-ess_new)/(ess_new);

%Kc1 = Kp/Kp1;
%Kc2 = Kp/Kp2;
Kc3 = Kp/Kp3;
%Kc4 = Kp/Kp4;

%Novas Funções de Transferencia

%num11_new = Kc1*num11;
%num12_new = Kc2*num12;
num21_new = Kc3*num21;
%num22_new = Kc4*num22;

%den11_new = den11;
%den12_new = den12;
den21_new = den21;
%den22_new = den22;

%Funções de Transferência

%TF1_tf_new = tf(num11_new, den11_new)
%[MG1_new, MF1_new, WMG1_new, WMF1_new] = margin(TF1_tf_new)

%TF2_tf_new = tf(num12_new, den12_new)
%[MG2_new, MF2_new, WMG2_new, WMF2_new] = margin(TF2_tf_new)

TF3_tf_new = minreal(tf(num21_new, den21_new))
[MG3_new, MF3_new, WMG3_new, WMF3_new] = margin(TF3_tf_new)

%TF4_tf_new = tf(num22_new, den22_new)
%[MG4_new, MF4_new, WMG4_new, WMF4_new] = margin(TF4_tf_new)

%Diagramas de BODE

%figure(5)
%bode(TF1_tf_new)
%margin(TF1_tf_new)
%grid on

%figure(6)
%bode(TF2_tf_new)
%margin(TF2_tf_new)
%grid on

figure(7)
bode(TF3_tf_new)
margin(TF3_tf_new)
grid on

%figure(8)
%bode(TF4_tf_new)
%margin(TF4_tf_new)
%grid on

%Ganho de baixas frequencias

%FT11
%[mag1_new, fase1_new, w1_new] = bode(TF1_tf_new);
%G1_new = mag1_new(1);

%FT12
%[mag2_new, fase2_new, w2_new] = bode(TF2_tf_new);
%G2_new = mag2_new(1);

%FT21
[mag3_new, fase3_new, w3_new] = bode(TF3_tf_new);
G3_new = mag3_new(1);

%FT22
%[mag4_new, fase4_new, w4_new] = bode(TF4_tf_new);
%G4_new = -mag4_new(1);

%Fase Máxima do Compensador
Mf_desejada = 50;

%phi1 = MF_desejada - MF1_new + 5;
%phi2 = MF_desejada - MF2_new + 5;
phi3 = Mf_desejada - MF3_new + 5;
%phi4 = MF_desejada - MF4_new + 5;

%Frequencia Máxima

%alpha1 = (1 - sind(phi1))/(1 + sind(phi1));
%alpha2 = (1 - sind(phi2))/(1 + sind(phi2));
alpha3 = (1 - sind(phi3))/(1 + sind(phi3));
%alpha4 = (1 - sind(phi4))/(1 + sind(phi4));

%G_new1 = -10*log10(Kc1*alpha1);
%G_new2 = -10*log10(Kc2alpha2);
G_w3_max = -10*log10(Kc3*alpha3);
%G_new4 = -10*log10(Kc4*alpha4);

%idx1 = find(20*log10(mag1_new) <= G_w1_max, 1);
%w1_max = w1_new(idx1);
%idx2 = find(20*log10(mag2_new) <= G_w2_max, 1);
%w2_max = w2_new(idx2);
idx3 = find(20*log10(mag3_new) <= G_w3_max, 1);
w3_max = w3_new(idx3);
%idx4 = find(20*log10(mag4_new) <= G_w4_max, 1);
%w4_max = w4_new(idx4);

%T1 = 1/(w1_max*sqrt(alpha1));
%T2 = 1/(w2_max*sqrt(alpha2));
T3 = 1/(w3_max*sqrt(alpha3));
%T4 = 1/(w4_max*sqrt(alpha4));

%Função do compensador
%num11_C1 = Kc1*[T1 1];
%num12_C2 = Kc2*[T2 1];
num21_C3 = Kc3*[T3 1];
%num22_C4 = Kc4*[T4 1];

%den11_C1 = [alpha1*T1 1];
%den12_C2 = [alpha2*T3 1];
den21_C3 = [alpha3*T3 1];
%den22_C4 = [alpha4*T4 1];

%TFC1 = minreal(tf(num11_C1, den11_C1));

%TFC2 = minreal(tf(num12_C2, den12_C2));

TFC3 = minreal(tf(num21_C3, den21_C3))

%TFC4 = minreal(tf(num22_C4, den22_C4))

%Diagramas de BODE

%figure(9)
%bode(TFC2)
%margin(TFC2)
%grid on

%figure(10)
%bode(TFC2)
%margin(TFC2)
%grid on

figure(11)
bode(TFC3)
margin(TFC3)
grid on

%figure(12)
%bode(TFC4)
%margin(TFC4)
%grid on

%Função de Transferencia em Malha Fechada

%FTMA3 = (TF1_tf*TFC1)
%FTMA3 = (TF2_tf*TFC2)
FTMA3 = (TF3_tf*TFC3)
%FFTMA3 = (TF4_tf*TFC4)

%Diagramas de BODE

%figure(13)
%bode(FTMA1)
%margin(FTMA1)
%grid on

%figure(14)
%bode(FTMA2)
%margin(FTMA2)
%grid on

figure(15)
bode(FTMA3)
margin(FTMA3)
grid on

%figure(16)
%bode(FTMA4)
%margin(FTMA4)
%grid on

%Resposta ao degrau
%figure (17)
%step (TF1_tf);
%hold on
%step (FTMA1);
%hold on
%grid on

%figure (18)
%step (TF2_tf);
%hold on
%step (FTMA3);
%hold on
%grid on

figure (19)
step(TF3_tf,'r');
hold on
step(FTMA3,'b');
hold on
legend('Sem Compensador', 'Com Compensador')
grid on

%figure (20)
%step (TF4_tf);
%hold on
%step (FTMA4);
%hold on
%grid on