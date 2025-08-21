Fs = 96e3;
t = 0:1/Fs:0.005;  % shorter time for plotting

% Example signal
f1 = 20e3;  % 1 kHz
f2 = 30e3; % 10 kHz
x = sin(2*pi*f1*t) + sin(2*pi*f2*t);

% Factors for sample rate conversion
L = 147;    % interpolation factor
M = 320;    % decimation factor

% Step 1: Interpolate
x_up = interp(x, L);   % zero-stuffing + internal lowpass

% Step 2: Design your own lowpass filter for anti-aliasing before decimation
% Passband = normalized wrt new Fs_up = Fs*L
Fs_up = Fs * L;
Pass_freq = 20e3;     % passband cutoff (Hz)
Stop_freq = 22e3;     % stopband start (Hz)
F_nyquist = Fs*L/2;


lpFilt = designfilt('lowpassfir', ...
    'PassbandFrequency', Pass_freq/(F_nyquist), ...
    'StopbandFrequency', Stop_freq/F_nyquist, ...
    'PassbandRipple', 0.01, ...
    'StopbandAttenuation', 100, ...
    'DesignMethod','kaiserwin');
fvtool(lpFilt)
b = lpFilt.Coefficients;
disp(length(b))


% Step 3: Filter
x_filt = filter(lpFilt, x_up);

% Step 4: Decimate
y = decimate(x_filt, M);

% Step 5: New sampling rate
Fs_new = Fs * (L/M);

fprintf('New Fs = %.2f Hz\n', Fs_new);

% Plot
subplot(3,1,1);
stem(0:100, x(1:101), 'filled', 'MarkerSize', 3)
title('Original (96 kHz)')

subplot(3,1,2);
stem(0:443, x_up(1:444), 'filled', 'MarkerSize', 3)
title('After Interpolation (L=147)')

subplot(3,1,3);
stem(0:80, y(1:81), 'filled', 'MarkerSize', 3)
title('After Decimation (M=320, Fs=44.1 kHz)')
