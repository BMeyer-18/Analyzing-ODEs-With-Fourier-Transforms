clear;

% Define system parameters
R = 2e6;
C = 1e-7;
L = 4e3;

omega_n = 1/sqrt(C*L);
zeta = sqrt(L/C)/R/2;

% Generate simulated values for Vin
t = linspace(0, 2, 1000);
Vin = 3*cos(2*pi*50*t) + 5*sin(2*pi*30*t);

% Take Discrete Fourier Transform of Vin(t) to get F(omega)
F_Vin = dft(Vin);

% plot F(omega) and save the figure
Fs = 1/(t(2)-t(1));
freqs = Fs/length(t)*(0:length(t)-1);

figure;
plot(freqs, abs(F_Vin))
exportgraphics(gca, 'Assets/example_ft.eps')