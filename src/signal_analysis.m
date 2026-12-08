% Signal transformation, Fourier analysis and Gaussian low-pass filtering
% EE/CE 301 Signals and Systems, AUM, Summer 2024. Code as submitted in docs/report.docx.

FS=50000;
t = linspace(-50,50,FS); % time-axis
f=linspace(-FS/2,FS/2,length(t));  % frequency axis
w=2*pi*f;
% Define the functions and parameters
r = @(t) t .* (t >= 0);
S = 7;
G = 8;
% Original signal x(t)
figure(1);
x = @(t) r(t + 1) - 2 * r(t) + r(t - 1);
x1 = x(t);
plot(t, x1, 'r-', 'LineWidth', 2);
xlabel('time in sec (t)');
ylabel('x(t)');
title('Plot of x(t)');
grid on;
xlim([-5, 5]);
% Time shifted signal x_shift(t)
figure(2);
x_shift = @(t) x(t - 0.2 * S);
x2 = x_shift(t);
plot(t, x2, 'Color', [1 0.5 0], 'LineWidth', 1.7);
xlabel('time in sec (t)');
ylabel('x\_shift(t)');
title('Plot of x\_shift(t)');
grid on;
xlim([-5, 5]);
% Time scaled signal x_scale(t)
figure(3);
x_scale = @(t) x_shift(t / G);
x3 = x_scale(t);
plot(t, x3, 'Color', [0.25, 0.88, 0.82], 'LineWidth', 1.7);
xlabel('time in sec (t)');
ylabel('x\_scale(t)');
title('Plot of x\_scale(t)');
grid on;
xlim([0, 25]);
% Amplitude scaled signal x_T(t)
figure(4);
A = 0.1 * G * S;
x_T = @(t) A * x_scale(t);
x4 = x_T(t);
plot(t, x4, 'Color', [0.63, 0.13, 0.94], 'LineWidth', 2);
xlabel('time in sec (t)');
ylabel('x\_T(t)');
title('Plot of x\_T(t)');
grid on;
xlim([0, 25]);
% Filter system h(t)
figure(5);
o = 1;
h = (exp(-t.^2 / (2 * (o)^2)) / (sqrt(2 * pi)) * o);
plot(t, h, 'Color', [0, 0, 0], 'LineWidth', 2);
xlabel('time in sec (t)');
ylabel('h(t)');
title('Plot of filter system h(t)');
grid on;
xlim([-5, 5]);
% Fourier Transform
% FT of x(t)
figure(6);
X1 = fft(x1)/(length(t)/100);
R1=fftshift(X1);
plot(w, abs(R1), 'r-', 'LineWidth', 1);
xlabel('angular frequency (rad/sec)');
ylabel('amplitude');
title('Plot of X(w)');
grid on;
xlim([-5000, 5000]);
% FT of x-t(t)
figure(7);
X4 = fft(x4)/(length(t)/100);
R2=fftshift(X4);
plot(w, abs(R2), 'Color', [0.63, 0.13, 0.94], 'LineWidth', 1);
xlabel('angular frequency (rad/sec)');
ylabel('amplitude');
title('Plot of X_T(w)');
grid on;
xlim([-500, 500]);
% FT of h(t)
figure(8);
H = fft(h)/(length(t)/100);
R3=fftshift(H);
plot(w, abs(R3),'Color',  [0, 0, 0], 'LineWidth', 1);
xlabel('angular frequency (rad/sec)');
ylabel('amplitude');
title('Plot of H(w)');
grid on;
xlim([-500, 500]);
%FT & IFT
% FT of y(t)
figure(9);
Y=X1.*H;
R3=fftshift(Y);
plot(w, abs(R3),'Color', [1, 0.75, 0.8], 'LineWidth', 2);
xlabel('angular frequency (rad/sec)');
ylabel('amplitude');
title('Plot of Y(w)');
grid on;
xlim([-500, 500]);
% y(t)
figure(10);
y = ifft(Y)*(length(t)/100);
R4=ifftshift(y);
plot(t, abs(R4),'Color', [1, 0.75, 0.8], 'LineWidth', 2);
xlabel('time(sec)');
ylabel('amplitude');
title('Plot of y(t)');
grid on;
xlim([-5, 5]);
% FT of y_t(t)
figure(11);
Y_T=X4.*H;
R5=fftshift(Y_T);
plot(w, abs(R5),'Color', [0.85, 0.7, 1], 'LineWidth', 2);
xlabel('angular frequency (rad/sec)');
ylabel('amplitude');
title('Plot of Y_T(w)');
grid on;
xlim([-500, 500]);
% y_t(t)
figure(12);
y_T = ifft(Y_T)*(length(t)/100);
R6=ifftshift(y_T);
plot(t, abs(R6),'Color', [0.85, 0.7, 1], 'LineWidth', 2);
xlabel('time(sec)');
ylabel('amplitude');
title('Plot of y_T(t)');
grid on;
xlim([-5, 25]);
% x(t) & y(t)
figure(13);
plot(t, x1, 'r-', 'LineWidth', 2);
hold on;
plot(t, abs(R4),'Color', [1, 0.75, 0.8], 'LineWidth', 2);
xlabel('time(sec)');
ylabel('amplitude');
title('x(t) &y(t)');
grid on;
xlim([-5, 5]);

