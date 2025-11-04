close all; clear all; clc

% --- Definición de vectores y matrices (código corregido) ---

% Punto original (vector columna 4x1)
ruvw = [-2; 7; 3; 1];

% Vector de traslación (vector columna 3x1)
p = [6; -3; 8];

% Matriz de rotación (usando funciones para grados)
R = roty(-90) * rotx(90);

% Matriz de transformación homogénea
T = [R, p; 0, 0, 0, 1];

% Aplicar la transformación
rxyz = T * ruvw;


% --- Preparación de la gráfica ---

figure;      % Crea una nueva ventana para la figura
hold on;     % Permite dibujar múltiples elementos en la misma gráfica
grid on;     % Muestra una rejilla para mejor visualización
axis equal;  % Asegura que las escalas en todos los ejes sean iguales
view(3);     % Establece una vista 3D estándar (azim= -37.5, elev = 30)

% --- Graficar los sistemas de coordenadas ---

% Origen del sistema de coordenadas mundial
origin = [0; 0; 0];

% Ejes del sistema mundial (X=Rojo, Y=Verde, Z=Azul)
quiver3(origin(1), origin(2), origin(3), 1, 0, 0, 'r', 'LineWidth', 2);
quiver3(origin(1), origin(2), origin(3), 0, 1, 0, 'g', 'LineWidth', 2);
quiver3(origin(1), origin(2), origin(3), 0, 0, 1, 'b', 'LineWidth', 2);

% Ejes del sistema transformado (originan en 'p')
% Las columnas de R son los nuevos ejes X, Y, Z
quiver3(p(1), p(2), p(3), R(1,1), R(2,1), R(3,1), 'r', 'LineStyle', '--');
quiver3(p(1), p(2), p(3), R(1,2), R(2,2), R(3,2), 'g', 'LineStyle', '--');
quiver3(p(1), p(2), p(3), R(1,3), R(2,3), R(3,3), 'b', 'LineStyle', '--');


% --- Graficar los puntos ---

% Punto original (círculo negro)
plot3(ruvw(1), ruvw(2), ruvw(3), 'ko', 'MarkerSize', 10, 'MarkerFaceColor', 'k');

% Punto transformado (cruz magenta)
plot3(rxyz(1), rxyz(2), rxyz(3), 'mx', 'MarkerSize', 12, 'LineWidth', 2);


% --- Añadir etiquetas y leyenda ---

xlabel('Eje X');
ylabel('Eje Y');
zlabel('Eje Z');
title('Visualización de Transformación Homogénea');
legend({'Eje X mundial', 'Eje Y mundial', 'Eje Z mundial', ...
        'Eje X transformado', 'Eje Y transformado', 'Eje Z transformado', ...
        'Punto Original', 'Punto Transformado'}, 'Location', 'northeastoutside');
hold off;

