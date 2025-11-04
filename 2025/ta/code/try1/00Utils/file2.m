% modelo cinematico directo
%constantes del robot
l1=5;
l4=1;
% valores de las articulciones
q1= 0;
d2=1.2;
d3=1.2;
q4=0;

% parametro de denavit harteberg
theta= deg2rad([q1 90 0 q4]);
d = [l1 d2 d3 l4];
a = [0 0 0 0]
alpha=deg2rad([0 90 0 0]);

%siguiente hacemos las matricesw de transformacion homogenea
A01 = matrizDenavitHartenberg(theta(1), d(1),a(1),alpha(1));
A12 = matrizDenavitHartenberg(theta(2), d(2),a(2),alpha(2));
A23 = matrizDenavitHartenberg(theta(3), d(3),a(3),alpha(3));
A34 = matrizDenavitHartenberg(theta(4), d(4),a(4),alpha(4));

% Modelo cinematico
T = A01 * A12 * A23 * A34;

dibujarSistemasDeEjesCoordenadosDeRobot();
