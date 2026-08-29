clc;
clear;
close;

// TE Modes in Rectangular Waveguide

a = 5*10^-2;              // a = 5 cm
b = 2.5*10^-2;            // b = 2.5 cm
f = 10*10^9;              // Operating frequency = 10 GHz
V = 3*10^8;               // Speed of light

disp("==============================================");
disp("RECTANGULAR WAVEGUIDE - TE MODES");
disp("a = 5 cm, b = 2.5 cm, f = 10 GHz");
disp("==============================================");

// ------------------------------------------------
// Calculate cutoff frequency for different TE modes
// ------------------------------------------------

modes = [1 0;
         0 1;
         1 1;
         2 0;
         2 1;
         3 0];

mprintf("%10s %20s %20s\n", ...
        "Mode", "Cutoff Frequency", "Propagation");

mprintf("------------------------------------------------------\n");

for i = 1:size(modes,1)

    m = modes(i,1);
    n = modes(i,2);

    fc = (V/(2*%pi))*sqrt((m*%pi/a)^2+(n*%pi/b)^2);

    if f > fc then
        propagation = "YES";
    else
        propagation = "NO";
    end

    mprintf("TE%d%d %15.3f GHz %15s\n", ...
            m, n, fc*10^-9, propagation);

end

// ------------------------------------------------
// TE10 Mode
// ------------------------------------------------

m = 1;
n = 0;

fc = (V/(2*%pi))*sqrt((m*%pi/a)^2+(n*%pi/b)^2);

disp(" ");
disp("==============================================");
disp("TE10 MODE");
disp("==============================================");

mprintf("Cutoff Frequency = %.3f GHz\n",fc*10^-9);

// Phase velocity
A = V/sqrt(1-(fc/f)^2);

mprintf("Phase Velocity = %.3f x 10^8 m/s\n",A*10^-8);

// Group velocity
B = V*V/A;

mprintf("Group Velocity = %.3f x 10^8 m/s\n",B*10^-8);

disp("==============================================");
