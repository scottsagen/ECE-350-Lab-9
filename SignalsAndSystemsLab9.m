% Signals and Systems Lab 9 
%% Part 1
% 1-1
t1 = 0:0.01:10;
A  = 3/2; % amplitude 1.5
f1 = 1.2;                     
f2 = 2.8;                       

% Signals
x1 = A * sin(2*pi*f1*t1);
x2 = A * sin(2*pi*f2*t1 + pi);

% 1-2
% Sampled signals
t_s  = t1(1:25:1001); 
x_s1 = x1(1:25:1001);         
x_s2 = x2(1:25:1001); 

% 1-3
figure(1); clf;

subplot(2,1,1);
plot(t1, x1, 'LineWidth', 1.2); hold on;
stem(t_s, x_s1, 'filled');
grid on; xlabel('Time (s)'); ylabel('Amplitude');
title('SS 1.2 Hz');
legend('x_1(t)','x_{s1}[n]');

subplot(2,1,2);
plot(t1, x2, 'LineWidth', 1.2); hold on;
stem(t_s, x_s2, 'filled');
grid on; xlabel('Time (s)'); ylabel('Amplitude');
title('SS 2.8 Hz');
legend('x_2(t)','x_{s2}[n]');

% 1-4
figure(2);

subplot(2,1,1);
stem(t_s, x_s1, 'filled');
grid on; xlabel('Time (s)'); ylabel('Amplitude');
title('SS 1.2 Hz ');

subplot(2,1,2);
stem(t_s, x_s2, 'filled');
grid on; xlabel('Time (s)'); ylabel('Amplitude');
title('SS 2.8 Hz ');

%% Part 3
% 3-1
[y1, fs] = audioread('knack.wav');   
ws  = 2*pi*fs;                       
fN  = fs/2;                          
wN  = 2*pi*fN;

% 3-3
idx = 180001:245536;                 
y1_shorter = y1(idx);
Y1_fft = abs(fft(y1_shorter));
N = numel(Y1_fft);

% 3-4
f = (0:N-1) * (fs/N);

% 3-5
figure; 
plot(f, Y1_fft); grid on
xlabel('Frequency (Hz)'); ylabel('Y_1(f) Magnitude');
title('SS Magnitude Spectrum ');
xline(fN, '--', 'Nyquist (Hz)');     % marks fs/2
xlim([0 fs]);                        

% 3-6 
%new parameters
y2 = y1_shorter(1:2:end);
Y2_fft = abs(fft(y2));
fs2 = fs/2;           
fN2 = fs2/2;             
f2 = (0:numel(Y2_fft)-1) * (fs2/numel(Y2_fft));

%Plot 
figure;
plot(f2, Y2_fft); grid on
xlabel('Frequency (Hz)'); ylabel('Y_2(f) Magnitude');
title('SS Magnitude Spectrum 2');
xline(fN2, '--', 'Nyquist (new)');

% 3-8 
y2_filt = decimate(y1_shorter, 2); 
Y2F_fft = abs(fft(y2_filt));
f2F = (0:numel(Y2F_fft)-1) * (fs2/numel(Y2F_fft));

% 3-10
y5 = y1_shorter(1:6:end);            
fs6 = fs/6; fN6 = fs6/2;             
y6_filt = decimate(y1_shorter, 6);   

% 3-11
y16     = y1_shorter(1:16:end);
y16_filt= decimate(y1_shorter, 16);
fs16 = fs/16; fN16 = fs16/2;