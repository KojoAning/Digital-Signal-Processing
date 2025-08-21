clc
Fs = 96e3;
t = 0:1/Fs:0.005;  % shorter time for plotting

% Example signal

f1 = 20e3;  % 1 kHz

f2 = 30e3; % 10 kHz
x = sin(2*pi*f1*t) + sin(2*pi*f2*t);

% Factors for sample rate conversion
L = 3;    % interpolation factor
M = 4;    % decimation factor

% Step 1: Interpolate
x_up = interp(x, L);   % zero-stuffing + internal lowpass

% Step 2: Design your own lowpass filter for anti-aliasing before decimation
% Passband = normalized wrt new Fs_up = Fs*L

Pass_freq = 20e3;     % passband cutoff (Hz)
Stop_freq = 22e3;     % stopband start (Hz)
F_nyquist = Fs*L/2;


lpFilt = designfilt('lowpassfir', ...
    'PassbandFrequency', Pass_freq/(F_nyquist), ...
    'StopbandFrequency', Stop_freq/F_nyquist, ...
    'PassbandRipple', 0.01, ...
    'StopbandAttenuation', 100, ...
    'DesignMethod','kaiserwin');
% fvtool(lpFilt)
b = lpFilt.Coefficients;
disp(length(b))


% Step 3: Filter
x_filt = filter(lpFilt, x_up);

% Step 4: Decimate
y = decimate(x_filt, M);

% Step 5: New sampling rate
Fs_new = Fs * (L/M);

fprintf('New Fs = %.2f Hz\n', Fs_new);

% stage 2

% Factors for sample rate conversion
L1 = 49;    % interpolation factor for stage 2
M1 = 80;    % decimation factor for stage 2

% Step 1: Interpolate
x_up_1 = interp(y, L1);   % zero-stuffing + internal lowpass 

% Step 2: Design your own lowpass filter for anti-aliasing before decimation
% Passband = normalized wrt new Fs_up = Fs*L
Fs_up = Fs * L1;
Pass_freq = 20e3;     % passband cutoff (Hz)
Stop_freq = 22e3;     % stopband start (Hz)
F_nyquist = F_nyquist*L1/2;


lpFilt1 = designfilt('lowpassfir', ...
    'PassbandFrequency', Pass_freq/F_nyquist, ...
    'StopbandFrequency',  Stop_freq/F_nyquist, ...
    'PassbandRipple', 0.01, ...
    'StopbandAttenuation', 100, ...
    'DesignMethod','kaiserwin');
% fvtool(lpFilt1)
b1 = lpFilt1.Coefficients;
disp(length(b1))
% Step 3: Filter

x_filt1 = filter(lpFilt1, x_up_1);

% Step 4: Decimate
y1 = decimate(x_filt1, M1);

% Step 5: New sampling rate
Fs_final = Fs_new * (L1/M1);
fprintf('New Fs = %.2f Hz\n', Fs_final);



% Plot
subplot(6,1,1);
stem(0:100, x(1:101), 'filled', 'MarkerSize', 3)
title('Original (96 kHz)')

subplot(6,1,2);
stem(0:443, x_up(1:444), 'filled', 'MarkerSize', 3)
title('After Interpolation (L=3)')

subplot(6,1,3);
stem(0:80, y(1:81), 'filled', 'MarkerSize', 3)
title('After Decimation (M=4, Fs=72 kHz)')

subplot(6,1,4);
stem(0:100, x_up_1(1:101), 'filled', 'MarkerSize', 3)
title('Original (42 kHz)')

subplot(6,1,5);
stem(0:443, x_up_1(1:444), 'filled', 'MarkerSize', 3)
title('After Interpolation (L=49)')

subplot(6,1,6);
stem(0:80, y1(1:81), 'filled', 'MarkerSize', 3)
title('After Decimation (M=80, Fs=44.1 kHz)')
