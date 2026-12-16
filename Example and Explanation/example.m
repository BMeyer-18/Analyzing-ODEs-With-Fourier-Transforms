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

% Take Discrete Fourier Transform of Vin(t) to get G(omega)
FT_Vin = dft(Vin);

% Use the derived formula to get the Fourier Transform of Vc(t) (F(omega))
omega = 0:length(FT_Vin)-1;
FT_Vc = -2i.*zeta.*omega.*omega_n.*FT_Vin./(omega_n.^2-omega.^2-2i*zeta.*omega.*omega_n);

% Plot G(omega) and F(omega), and save the figure
Fs = 1/(t(2)-t(1));
freqs = Fs/length(t)*(0:length(t)-1);
figure;
plot(freqs, abs(FT_Vin)); hold on
plot(freqs, abs(FT_Vc))
legend('$\mathcal{F}[V_{in}(t)](\omega)$', '$\mathcal{F}[V_{in}(t)](\omega)$', interpreter='latex')
xlabel('Frequency (Hz)')
ylabel('DFT of Signal')
title('Discrete Fourier Transform - RLC Circuit Example')
subtitle('$V_{in}=3\cos(2\pi50t)+5\sin(2\pi30t)$', Interpreter='latex')
exportgraphics(gca, 'Assets/example_dft.eps')

% Take the Inverse Discrete Fourier Transform of F(omega) to get Vc(t)
Vc = idft(FT_Vc);

% Plot Vin(t) and Vc(t), and save the figure
figure;
plot(t, Vin); hold on
plot(t, Vc)
legend('$V_{in}(t)$', '$V_C(t)$', interpreter='latex')
xlabel('Time (s)')
ylabel('Voltage (V)')
title('Inverse Descrete Fourier Transform - RLC Circuit Example')
subtitle('$V_{in}=3\cos(2\pi50t)+5\sin(2\pi30t)$', Interpreter='latex')
exportgraphics(gca, 'Assets/example_idft.eps')