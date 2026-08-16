clc;
clear;
close;

// Fixed characteristic impedance
Zo=50;

// Variable load impedance
ZR=[650 700 750 800 850];

printf("Zo = 50 ohms\n\n");

printf("============================================\n");
printf(" ZL(ohms)    Simulation SWR    Theoretical SWR\n");
printf("============================================\n");

for i=1:length(ZR)

    // Reflection coefficient
    K=(ZR(i)-Zo)/(ZR(i)+Zo);

    // Simulation SWR
    ampK=sqrt(real(K)^2+imag(K)^2);
    S=(1+ampK)/(1-ampK);

    // Theoretical SWR
    St=(1+abs(K))/(1-abs(K));

    printf(" %d\t\t %.2f\t\t %.2f\n",ZR(i),S,St);

end

printf("============================================\n");

// Verification when ZL = Z0
ZR=50;

K=(ZR-Zo)/(ZR+Zo);
S=(1+abs(K))/(1-abs(K));

printf("\nVerification: When ZL = Z0 = 50 ohms\n");
printf("Reflection coefficient = %.2f\n",K);
printf("SWR = %.2f\n",S);
