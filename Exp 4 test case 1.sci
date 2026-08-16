clear;
clc;

// Constants
Zo = 60;
f = 100*(10^6);
lambda = 300/(f*(10^-6));

// Load resistance values
ZR = [100 150 200 250 300 350];

// Load angle
angle = 30*(%pi/180);

printf("Constants: Zo = %d ohms, f = 100 MHz\n",Zo);
printf("Lambda = %.2f meters\n\n",lambda);

printf("============================================================\n");
printf(" ZR (ohms)    Point of attachment(cm)    Stub length(cm)\n");
printf("============================================================\n");

for k = 1:length(ZR)

    // Normalized load admittance
    g = (Zo/ZR(k))*cos(angle);
    b = -(Zo/ZR(k))*sin(angle);

    // Quadratic equation coefficients
    A = g^2 + b^2 - g;
    B = -2*b;
    C = 1 - g;

    // Two possible solutions for tan(beta*d)
    t1 = (-B + sqrt(B^2 - 4*A*C))/(2*A);
    t2 = (-B - sqrt(B^2 - 4*A*C))/(2*A);

    // Select smaller positive distance
    if t1 > 0 then
        t = t1;
    else
        t = t2;
    end

    // Point of attachment
    d = atan(t)/(2*%pi);
    d = d*lambda;

    // Admittance at attachment point
    y = (g + %i*(b+t))/(1 + %i*g*t - b*t);

    // Susceptance
    Bstub = imag(y);

    // Short-circuited stub length
    if Bstub > 0 then
        theta_stub = %pi - atan(1/Bstub);
    else
        theta_stub = atan(1/Bstub) + %pi;
    end

    lstub = (theta_stub/(2*%pi))*lambda;

    // Convert to cm
    dcm = d*100;
    lstubcm = lstub*100;

    printf("   %d             %.2f                    %.2f\n", ...
           ZR(k), dcm, lstubcm);

end

printf("============================================================\n");
