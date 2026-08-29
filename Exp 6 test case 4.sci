clc;
clear;

// Q-Factor of Rectangular Cavity Resonator
// TE101 Mode

a = 5*10^-2;              // a = 5 cm
c = 10*10^-2;             // c = 10 cm
C = 5.8*10^7;             // Conductivity of copper
Uo = 4*%pi*10^-7;         // Permeability of free space
f101 = 3.335*10^9;        // Resonant frequency

// Surface resistance term
d = sqrt(1/(%pi*f101*Uo*C));

disp("==============================================");
disp("Calculation of Q-Factor for Varying b");
disp("a = 5 cm, c = 10 cm");
disp("==============================================");

mprintf("%8s %8s %8s %15s\n", ...
        "a(cm)", "b(cm)", "c(cm)", "Q-Factor");

mprintf("----------------------------------------------\n");

// Vary b from 3 cm to 5 cm
for b_cm = 3:0.5:5

    b = b_cm*10^-2;

    // Q-factor calculation
    Q = ((a*a+c*c)*a*b*c) / ...
        (d*(2*b*(a^3+c^3)+a*c*(a*a+c*c)));

    mprintf("%8.1f %8.1f %8.1f %15.3f\n", ...
            a*100, b_cm, c*100, Q);

end

disp("==============================================");
