clear;
clc;

// Given values
Zr = 100;
Zs = 50;

// Characteristic impedance
Ro = sqrt(Zs * Zr);

// Frequencies in MHz
f = [100 200 300 500];

// Speed of light
c = 300 * 10^6;

printf("Zr = %d ohms   Zin = %d ohms\n\n", Zr, Zs);

// TABLE 1
printf("=========================================\n");
printf(" Zs(ohms)\t Zr(ohms)\t Ro(ohms)\n");
printf("=========================================\n");
printf(" %d\t\t %d\t\t %.2f\n", Zs, Zr, Ro);
printf("=========================================\n\n");

// TABLE 2
printf("=============================================\n");
printf(" Frequency(MHz)\t Length of Lambda/4 (m)\n");
printf("=============================================\n");

for i = 1:length(f)
    L = c / (f(i) * 10^6 * 4);
    printf(" %d\t\t\t %.3f\n", f(i), L);
end

printf("=============================================\n");
