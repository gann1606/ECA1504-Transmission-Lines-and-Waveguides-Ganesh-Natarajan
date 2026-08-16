clear;
clc;

// Common parameters
f=2.5*(10^3);
G=4*(10^-6);
C=8*(10^-6);
w=2*%pi*f;

//====================================================
// VARIABLE R
// L=3.5 mH/km, G and C constant
//====================================================

L=3.5*(10^-3);
R=[10 20 30 40 50];

printf("VARIABLE R\n");
printf("Constants L=3.5mH; f=2.5KHz; G=4*(10^-6); C=8*(10^-6)\n\n");

printf("==========================================================================\n");
printf("R(ohms)   Z0(ohms)       Alpha Sim    Beta Sim    Alpha Theory   Beta Theory\n");
printf("==========================================================================\n");

for i=1:length(R)

    Z=R(i)+(%i*w*L);
    Y=G+(%i*w*C);

    Zo=sqrt(Z/Y);
    Gamma=sqrt(Z*Y);

    a=real(Gamma);
    b=imag(Gamma);

    // Theoretical values
    ath=(R(i)/2)*sqrt(C/L)+(G/2)*sqrt(L/C);
    bth=w*sqrt(L*C);

    printf("%d\t  %.2f-j%.2f\t %.4f\t    %.4f\t    %.4f\t       %.4f\n", ...
    R(i),real(Zo),-imag(Zo),a,b,ath,bth);

end

printf("==========================================================================\n\n");

//====================================================
// VARIABLE L
// R=10 ohms/km, G and C constant
//====================================================

R=10;
L=[3.5 6 8.5 11]*(10^-3);

printf("VARIABLE L\n");
printf("Constants R=10ohms; f=2.5KHz; G=4*(10^-6); C=8*(10^-6)\n\n");

printf("============================================================================\n");
printf("L(mH)     Z0(ohms)       Alpha Sim    Beta Sim    Alpha Theory   Beta Theory\n");
printf("============================================================================\n");

for i=1:length(L)

    Z=R+(%i*w*L(i));
    Y=G+(%i*w*C);

    Zo=sqrt(Z/Y);
    Gamma=sqrt(Z*Y);

    a=real(Gamma);
    b=imag(Gamma);

    // Theoretical values
    ath=(R/2)*sqrt(C/L(i))+(G/2)*sqrt(L(i)/C);
    bth=w*sqrt(L(i)*C);

    printf("%.1f\t  %.2f-j%.2f\t %.4f\t    %.4f\t    %.4f\t       %.4f\n", ...
    L(i)*1000,real(Zo),-imag(Zo),a,b,ath,bth);

end

printf("============================================================================\n");
