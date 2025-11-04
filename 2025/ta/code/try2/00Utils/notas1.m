close all; clear all; clc

% ruvw debe ser un vector columna (4x1)
ruvw = [-2 7 3 1]';

% p debe ser un vector columna (3x1)
p = [6 -3 8]';

% Suponiendo que rotx y roty devuelven matrices de 3x3
% y que usan grados (en Octave/MATLAB a menudo usan radianes)
R = roty(-90)*rotx(90); % Usando rotyd/rotxd para grados

% La construcción de T ahora es correcta
T = [R p; 0 0 0 1];

% La multiplicación ahora es dimensionalmente correcta (4x4 * 4x1)
rxyz = T*ruvw;

disp(rxyz)

