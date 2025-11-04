close all; clear all; clc

l1 = 5;
l2 = 5;


q1 = 90;
q2 = -40;

x = l1 * cosd(q1) + l2 * cosd(q1 + q2);
y = l1 * sind(q1) + l2 * sind(q1 + q2);

sprintf('Para q1=%.2fº y q2=%.2fº el efector final se posiciona en : nx=%.2f, y=%.2f\n', q1, q2, x, y);
