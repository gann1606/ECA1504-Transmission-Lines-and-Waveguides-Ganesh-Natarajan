clc;
clear;
close;

// Fixed load impedance
ZR=50;

// Variable characteristic impedance
Zo=[250 300 350 400 50];

printf("ZR=50 ohms   Variable: Zo\n\n");

printf("============================================\n");
printf(" Zo Ohms       Simulation Results    Theoretical Results\n");
printf("               SWR                  SWR\n");
printf("============================================\n");

for i=1:length(Zo)

    // Reflection coefficient
    K=(ZR-Zo(i))/(ZR+Zo(i));

    // Simulation SWR
    ampK=sqrt((real(K))^2+(imag(K))^2);
    S=(1+ampK)/(1-ampK);

    // Theoretical SWR
    St=(1+abs(K))/(1-abs(K));

    printf(" %d\t\t %.2f\t\t\t %.2f\n",Zo(i),S,St);

end

printf("============================================\n");
