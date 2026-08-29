clc;
clear;

// Rectangular Cavity Resonator - TE101 Mode

a = 4*10^-2;              // a = 4 cm
b = 3*10^-2;              // b = 3 cm
C = 5.8*10^7;             // Conductivity of copper
Uo = 4*%pi*10^-7;         // Permeability of free space
f101 = 3.335*10^9;        // TE101 resonant frequency

// Surface resistance term
d = sqrt(1/(%pi*f101*Uo*C));

disp("==============================================");
disp("Q-FACTOR FOR VARYING c");
disp("a = 4 cm, b = 3 cm");
disp("==============================================");

mprintf("%8s %8s %8s %15s\n", ...
        "a(cm)", "b(cm)", "c(cm)", "Q Factor");

mprintf("----------------------------------------------\n");

// Vary c from 8 cm to 12 cm
for c_cm = 8:1:12

    c = c_cm*10^-2;

    // Q-factor formula for TE101 mode
    Q = ((a*a+c*c)*a*b*c) / ...
        (d*(2*b*(a^3+c^3)+a*c*(a*a+c*c)));

    mprintf("%8.1f %8.1f %8.1f %15.3f\n", ...
            a*100, b*100, c_cm, Q);

end

disp("==============================================");
