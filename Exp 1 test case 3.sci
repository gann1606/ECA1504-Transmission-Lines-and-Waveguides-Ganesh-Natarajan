clear;
clc;

// Common parameters
R=10;
L=3*(10^-3);
G=4*(10^-6);
C=8*(10^-6);

//====================================================
// VARIABLE FREQUENCY
//====================================================

f=[2 4 6 8 10]*(10^3);

printf("VARIABLE FREQUENCY\n");
printf("Constants R=10 ohms; L=3mH; G=4*(10^-6); C=8*(10^-6)\n\n");

printf("==========================================================================\n");
printf("S.No  f(Hz)     Z0(ohms)       Alpha Sim    Beta Sim    Alpha Theory   Beta Theory\n");
printf("==========================================================================\n");

for i=1:length(f)

    w=2*%pi*f(i);

    Z=R+(%i*w*L);
    Y=G+(%i*w*C);

    // Characteristic impedance
    Zo=sqrt(Z/Y);

    // Propagation constant
    Gamma=sqrt(Z*Y);

    a=real(Gamma);
    b=imag(Gamma);

    // Theoretical values
    ath=(R/2)*sqrt(C/L)+(G/2)*sqrt(L/C);
    bth=w*sqrt(L*C);

    printf("%d     %.0f     %.2f-j%.2f     %.4f       %.4f       %.4f        %.4f\n", ...
    i,f(i),real(Zo),-imag(Zo),a,b,ath,bth);

end

printf("==========================================================================\n\n");

//====================================================
// VARIABLE CAPACITANCE
//====================================================

R=10;
L=3*(10^-3);
G=4*(10^-6);
f=2.5*(10^3);

C=[8 10 12 14 16]*(10^-6);

printf("VARIABLE CAPACITANCE\n");
printf("Constants R=10 ohms; L=3mH; f=2.5KHz; G=4*(10^-6)\n\n");

printf("==========================================================================\n");
printf("S.No  C(F)       Z0(ohms)       Alpha Sim    Beta Sim    Alpha Theory   Beta Theory\n");
printf("==========================================================================\n");

for i=1:length(C)

    w=2*%pi*f;

    Z=R+(%i*w*L);
    Y=G+(%i*w*C(i));

    // Characteristic impedance
    Zo=sqrt(Z/Y);

    // Propagation constant
    Gamma=sqrt(Z*Y);

    a=real(Gamma);
    b=imag(Gamma);

    // Theoretical values
    ath=(R/2)*sqrt(C(i)/L)+(G/2)*sqrt(L/C(i));
    bth=w*sqrt(L*C(i));

    printf("%d     %.0f uF     %.2f-j%.2f     %.4f       %.4f       %.4f        %.4f\n", ...
    i,C(i)*10^6,real(Zo),-imag(Zo),a,b,ath,bth);

end

printf("==========================================================================\n");
