clc;
clear;

// ------------------------------------------------------
// RECTANGULAR CAVITY RESONATOR - Q FACTOR OPTIMIZATION
// TE101 MODE
// ------------------------------------------------------

C = 5.8*10^7;              // Conductivity of copper (S/m)
Uo = 4*%pi*10^-7;          // Permeability of free space
f101 = 3.335*10^9;         // Resonant frequency (Hz)

// Surface resistance related term
d = sqrt(1/(%pi*f101*Uo*C));

// ------------------------------------------------------
// Dimensions to be tested
// Change these values according to the dimensions
// given in your question/table.
// ------------------------------------------------------

a_values = [3 4 5]*10^-2;
b_values = [2 3 4]*10^-2;
c_values = [4 5 6]*10^-2;

// ------------------------------------------------------
// Initialize maximum Q
// ------------------------------------------------------

Qmax = 0;
best_a = 0;
best_b = 0;
best_c = 0;

// ------------------------------------------------------
// Calculate Q-factor for every combination
// ------------------------------------------------------

disp("======================================================");
disp(" Q-FACTOR OPTIMIZATION OF RECTANGULAR CAVITY");
disp("======================================================");

mprintf("%8s %8s %8s %15s\n", ...
        "a(cm)", "b(cm)", "c(cm)", "Q Factor");

mprintf("------------------------------------------------------\n");

for i = 1:length(a_values)

    for j = 1:length(b_values)

        for k = 1:length(c_values)

            a = a_values(i);
            b = b_values(j);
            c = c_values(k);

            // Q-factor equation
            Q = ((a*a+c*c)*a*b*c) / ...
                (d*(2*b*(a^3+c^3)+a*c*(a*a+c*c)));

            // Display result
            mprintf("%8.1f %8.1f %8.1f %15.3f\n", ...
                    a*100, b*100, c*100, Q);

            // Find maximum Q
            if Q > Qmax then
                Qmax = Q;
                best_a = a;
                best_b = b;
                best_c = c;
            end

        end

    end

end

// ------------------------------------------------------
// Display optimum dimensions
// ------------------------------------------------------

disp(" ");
disp("======================================================");
disp(" OPTIMUM RESULT");
disp("======================================================");

mprintf("Optimum a = %.1f cm\n",best_a*100);
mprintf("Optimum b = %.1f cm\n",best_b*100);
mprintf("Optimum c = %.1f cm\n",best_c*100);
mprintf("Maximum Q Factor = %.3f\n",Qmax);

disp("======================================================");
