clear;
clc;

// Given parameters
R=10;
L=3.5*(10^-3);
G=4*(10^-6);
C=8*(10^-6);
f=2*(10^3);

w=2*%pi*f;

// Series impedance and shunt admittance
Z=R+(%i*w*L);
Y=G+(%i*w*C);

// Characteristic impedance
Zo=sqrt(Z/Y);

// Propagation constant
Gm=sqrt(Z*Y);

// Simulation results
alpha=real(Gm);
beta=imag(Gm);

printf("Zo = %f + j(%f) ohms\n",real(Zo),imag(Zo));
printf("Simulation Alpha = %f neper/km\n",alpha);
printf("Simulation Beta = %f radians/km\n",beta);

// Theoretical results
alpha_th=(R/2)*sqrt(C/L)+(G/2)*sqrt(L/C);
beta_th=w*sqrt(L*C);

printf("Theoretical Alpha = %f neper/km\n",alpha_th);
printf("Theoretical Beta = %f radians/km\n",beta_th);
