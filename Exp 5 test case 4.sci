clc;
clear;
close;

// TE Modes in Rectangular Waveguide

a = 3*10^-2;          // Width = 3 cm
b = 1.5*10^-2;        // Height = 1.5 cm
f = 12*10^9;          // Operating frequency = 12 GHz
V = 3*10^8;           // Speed of light

// --------------------------------------------------
// Calculate cutoff frequency for different TE modes
// --------------------------------------------------

modes = [1 0;
         2 0;
         0 1;
         1 1;
         2 1;
         0 2];

disp("==============================================");
disp("TE MODE ANALYSIS");
disp("==============================================");

mprintf("%10s %20s %20s\n", ...
        "Mode", "Cutoff Frequency", "Propagation");

mprintf("----------------------------------------------\n");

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

// --------------------------------------------------
// TE10 Mode
// --------------------------------------------------

m = 1;
n = 0;

fc = (V/(2*%pi))*sqrt((m*%pi/a)^2+(n*%pi/b)^2);

disp(" ");
disp("==============================================");
disp("PROGRAM OUTPUT FOR TE10 MODE");
disp("==============================================");

mprintf("Cutoff Frequency = %.3f GHz\n",fc*10^-9);

// Phase velocity
A = V/sqrt(1-(fc/f)^2);

mprintf("Phase Velocity = %.3f Mm/sec\n",A*10^-6);

// Group velocity
B = V*V/A;

mprintf("Group Velocity = %.3f Mm/sec\n",B*10^-6);
