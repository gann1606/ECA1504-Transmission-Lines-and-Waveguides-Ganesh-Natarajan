clear;
clc;

// Fixed load impedance
Zr = 100;

// Variable input impedance
Zs = [25 50 75 100];

// Operating frequency = 2 GHz
f = 2 * (10^9);

// Quarter-wave transformer length
L = 300 / (f * 10^-6);

// Display heading
printf("ZR = 100 ohms   Frequency = 2 GHz\n\n");

// Table heading
printf("====================================\n");
printf(" Zin(ohms)\t Ro(ohms)\n");
printf("====================================\n");

// Calculate characteristic impedance
for i = 1:length(Zs)
    Ro = sqrt(Zs(i) * Zr);
    printf(" %d\t\t %.2f\n", Zs(i), Ro);
end

printf("====================================\n");

printf("\nLength of lambda/4 transformer = %f meters\n", L);
