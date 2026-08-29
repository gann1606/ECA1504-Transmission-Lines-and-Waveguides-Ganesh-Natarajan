clc;
clear;
close;

// --------------------------------------------------
// Rectangular Waveguide - TE10 Mode
// Frequency = 8 GHz
// Width variation: a = 4 cm and 3 cm
// Height b = 2 cm
// --------------------------------------------------

c = 3e8;          // Speed of light (m/s)
f = 8e9;          // Operating frequency (Hz)
m = 1;             // TE10 mode
n = 0;             // TE10 mode

// ==================================================
// CASE 1: Original dimensions
// a = 4.0 cm, b = 2.0 cm
// ==================================================

a = 4.0e-2;
b = 2.0e-2;

// Cutoff frequency for TE10
fc1 = (c/2) * sqrt((m/a)^2 + (n/b)^2);

// Phase velocity
vp1 = c / sqrt(1 - (fc1/f)^2);

// Group velocity
vg1 = c * sqrt(1 - (fc1/f)^2);

disp("==============================================");
disp("CASE 1: Original Waveguide");
disp("a = 4.0 cm, b = 2.0 cm");
disp("f = 8 GHz");
disp("==============================================");

mprintf("Cutoff Frequency (fc) = %.3f GHz\n", fc1/1e9);
mprintf("Phase Velocity (vp)   = %.3f x 10^8 m/s\n", vp1/1e8);
mprintf("Group Velocity (vg)   = %.3f x 10^8 m/s\n", vg1/1e8);


// ==================================================
// CASE 2: Reduced width
// a = 3.0 cm, b = 2.0 cm
// ==================================================

a = 3.0e-2;
b = 2.0e-2;

// Cutoff frequency for TE10
fc2 = (c/2) * sqrt((m/a)^2 + (n/b)^2);

// Phase velocity
vp2 = c / sqrt(1 - (fc2/f)^2);

// Group velocity
vg2 = c * sqrt(1 - (fc2/f)^2);

disp(" ");
disp("==============================================");
disp("CASE 2: Reduced Width");
disp("a = 3.0 cm, b = 2.0 cm");
disp("f = 8 GHz");
disp("==============================================");

mprintf("Cutoff Frequency (fc) = %.3f GHz\n", fc2/1e9);
mprintf("Phase Velocity (vp)   = %.3f x 10^8 m/s\n", vp2/1e8);
mprintf("Group Velocity (vg)   = %.3f x 10^8 m/s\n", vg2/1e8);


// ==================================================
// TABLE: Variation with Waveguide Width
// ==================================================

width = [4.0 3.5 3.0 2.5 2.0];

disp(" ");
disp("==============================================================");
disp("Variation of Phase and Group Velocities with Width");
disp("==============================================================");

mprintf("%10s %15s %18s %18s\n", ...
        "Width(cm)", "fc(GHz)", "vp(10^8 m/s)", "vg(10^8 m/s)");
mprintf("--------------------------------------------------------------\n");

for i = 1:length(width)

    a = width(i) * 1e-2;

    // TE10 cutoff frequency
    fc = c/(2*a);

    // Check whether wave propagates
    if f > fc then

        // Phase velocity
        vp = c/sqrt(1-(fc/f)^2);

        // Group velocity
        vg = c*sqrt(1-(fc/f)^2);

        mprintf("%10.1f %15.3f %18.3f %18.3f\n", ...
                width(i), fc/1e9, vp/1e8, vg/1e8);

    else

        mprintf("%10.1f %15.3f %18s %18s\n", ...
                width(i), fc/1e9, "No propagation", "No propagation");

    end

end

disp("==============================================================");
