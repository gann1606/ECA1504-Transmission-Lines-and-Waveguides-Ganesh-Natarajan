clc;
clear;

// Q-Factor of Rectangular Cavity Resonator

b = 4*10^-2;              // b = 4 cm
c = 10*10^-2;             // c = 10 cm
C = 5.8*10^7;             // Conductivity of copper
Uo = 4*%pi*10^-7;         // Permeability of free space
f101 = 3.335*10^9;        // TE101 resonant frequency

// Surface resistance term
d = sqrt(1/(%pi*f101*Uo*C));

disp("==============================================");
disp(" Q-FACTOR FOR VARYING a");
disp(" b = 4 cm, c = 10 cm");
disp("==============================================");

mprintf("%8s %8s %8s %15s\n", ...
        "a(cm)", "b(cm)", "c(cm)", "Q Factor");

mprintf("----------------------------------------------\n");

// Vary a from 4 cm to 6 cm in steps of 0.5 cm
for a_cm = 4:0.5:6

    a = a_cm*10^-2;

    // Q-factor calculation
    Q = ((a*a+c*c)*a*b*c) / ...
        (d*(2*b*(a^3+c^3)+a*c*(a*a+c*c)));

    mprintf("%8.1f %8.1f %8.1f %15.3f\n", ...
            a_cm, b*100, c*100, Q);

end

disp("==============================================");
