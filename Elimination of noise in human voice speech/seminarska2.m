[signal, fs] = audioread("1.danes_je_lep_dan_klarinet_22050.wav");

N = length(signal);   % number of samples
f = fs*(0:N-1)/N;     % frequency which is used for plotting
ftx  = fft(signal);

tiledlayout(3,1); 

nexttile;             % plotting the input signal
plot(f, abs(ftx), 'r'); 
xlim([0 fs/2]);       % limit to Nyquist frequency
title('Sound record frequencies');

w = 2*pi*438.5/fs;    % angular frequency of clarinet's tone
n = (0:N-1);

% Clarinet equation
x = cos(w * n) + 0.375 * cos(3*w*n) + 0.581 * cos(5*w*n) + 0.382 * cos(7*w*n)... 
    + 0.141*cos(9*w*n) +0.028*cos(11*w*n)+ 0.009 *cos(13*w*n);
% synthesized clarinet signal

ftklarinet = fft(x);

nexttile;             % plotting the synthesized clarinet signal
plot(f, abs(ftklarinet), 'g');
xlim([0 fs/2]);
title('Clarinet frequencies');

% Filtering
bnds = bandstop(signal, [415 465], fs); % 438 Hz
bnds = bandstop(bnds, [1295 1345], fs); % 3*438 Hz
bnds = bandstop(bnds, [2174 2224], fs); % 5*438 Hz 
bnds = bandstop(bnds, [3055 3105], fs); % ...
bnds = bandstop(bnds, [3935 3985], fs);
bnds = bandstop(bnds, [4815 4865], fs);
bnds = bandstop(bnds, [5675 5725], fs);

% with the bandstop I remove narrow frequency around the clarinet harmonic

soundsc(bnds, fs);    % playing the filtered sound

ftb = fft(bnds);

nexttile;             % plotting the filtered sound
plot(f, abs(ftb), 'b'); 
title('Signal frequencies after filtering');
xlim([0 fs/2]);

audiowrite("filtered.wav", bnds, fs);
