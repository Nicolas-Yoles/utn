close all; clear all; clc

rotacionY = roty(-53)
 p1 = [-5,-1,-1]
 matrizTHY = [rotacionY,p1';0 0 0 1]
 rotacionZ = rotz(59)
 p2 = [-7,-3,-4]
 matrizTHZ = [rotacionZ,p2;0 0 0 1]
 matrizTHZ*matrizTHY
 r = [-4,-1,-7,1]'
 ans * r
