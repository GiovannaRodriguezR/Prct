clear;
close all;
clc;

%Ejercicio 1
num1 = [1 2];
den1 = [1 3 4];
 
[A1,B1,C1,D1] = tf2ss(num1, den1);
 
A1
B1
C1
D1

%Ejercicio 2
num2_1 = [1];
num2_2 = [1 3];
den2 = [1 2 1 1];

[A2_1,B2_1,C2_1,D2_1] = tf2ss(num2_1,den2);
[A2_1,B2_2,C2_2,D2_2] = tf2ss(num2_2,den2);

A2 = A2_1;
B2 = [B2_1 B2_2];
C2 = C2_1;
D2 = [D2_1 D2_2];

A2
B2
C2
D2

%Ejercicio 3
num3_1 = [1 1 1];
num3_2 = [1 2];
den3 = [1 5 6 4 2];

[A3,B3,C3_1,D3_1] = tf2ss(num3_1, den3);
[A3,B3,C3_2,D3_2] = tf2ss(num3_2, den3);

C3 = [C3_1, C3_2];
D3 = [D3_1, D3_2];

A3
B3
C3
D3

%Ejercicio 4
num11 = [1 1];
num12 = [2 5];
num21 = [1 0];
num22 = [1 2];
den11 = [1 0];
den12 = [1 2];
den21 = [1 3];
den22 = [1 3];

num4 = {num11 num12; num21 num22};
den4 = {den11 den12; den21 den22};

G = tf(num4, den4);

sys_ss = ss(G);

[A4_1,B4_1,C4_1,D4_1] = tf2ss(num4{1,1}, den4{1,1});
[A4_2,B4_2,C4_2,D4_2] = tf2ss(num4{1,2}, den4{1,2});
[A4_3,B4_3,C4_3,D4_3] = tf2ss(num4{2,1}, den4{2,1});
[A4_4,B4_4,C4_4,D4_4] = tf2ss(num4{2,2}, den4{2,2});

A4 = A1;
B4 = [B4_1 B4_2];
C4 = [C4_1; C4_3];
D4 = [D4_1 D4_2; D4_3 D4_4];

A4
B4
C4
D4

G_check = tf(sys_ss);

% % disp('Matriz D: ');
% % disp(sys_ss.D4);
% 
% [num4_check, den4_check] = ss2tf(A4,B4,C4,D4);
% 
% disp('Numeradores de cada salida respecto a cada entrada: ');
% disp(num4_check);
% 
% disp('Denominadores comunes de cada salida: ');
% disp(den4_check);