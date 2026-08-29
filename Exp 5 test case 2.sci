clc;
clear;
close;

// TE10 Mode

a = 2.5*10^-2;
b = 1.25*10^-2;
f = 15*10^9;
V = 3*10^8;

// TE10 mode
m = 1;
n = 0;

// Cutoff frequency
fc = (V/(2*%pi))*sqrt((m*%pi/a)^2+(n*%pi/b)^2);

disp("Cut off frequency = ",fc*10^-9);

// Phase velocity
A = V/sqrt(1-(fc/f)^2);

disp("Phase velocity in Mm/sec = ",A*10^-6);

// Group velocity
B = V*V/A;

disp("Group velocity in Mm/sec = ",B*10^-6);
