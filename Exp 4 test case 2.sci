clear;
clc;

// Constant load impedance and frequency
ZR=100;
f=100*(10^6);

// Characteristic impedance values
Zo=[600 900 1200 1500 1800];

// Wavelength
lo=300/(f*(10^-6));

printf("Constants ZR = 100<30 degrees ohms; f=100*(10^6);\n\n");

printf("============================================================\n");
printf(" Zo(ohms)    Point of attachment    Length of short-circuited stub(cm)\n");
printf("============================================================\n");

for i=1:length(Zo)

    // Point of attachment
    Ls=(lo/(2*%pi))*(atan(sqrt(ZR/Zo(i))));

    // Length of short-circuited stub
    Lt=(lo/(2*%pi))*(%pi+(atan(sqrt(ZR*Zo(i)))/(ZR-Zo(i))));

    printf(" %d\t\t %.2f\t\t\t %.2f\n", ...
    Zo(i),Ls*(10^2),Lt*(10^2));

end

printf("============================================================\n");
