% Compare causal FIR and IIR low-pass filters using base MATLAB.
clear; close all; clc;
rng(42);
fs = 1000; t = (0:2*fs-1)/fs;
clean = sin(2*pi*10*t);
noisy = clean + 0.6*sin(2*pi*180*t) + 0.25*randn(size(t));
N = 11; b = ones(1,N)/N;
firOut = filter(b,1,noisy);
fc = 40; alpha = exp(-2*pi*fc/fs);
iirOut = filter(1-alpha,[1 -alpha],noisy);
% Align FIR group delay; IIR comparison includes phase distortion.
d = (N-1)/2; idx = 101:length(t)-d;
ref = clean(idx);
signals = {noisy(idx),firOut(idx+d),iirOut(idx)};
labels = {'Noisy','FIR (delay aligned)','IIR (causal)'};
for k=1:3
    err = signals{k}-ref;
    snrDb = 10*log10(sum(ref.^2)/sum(err.^2));
    rmse = sqrt(mean(err.^2));
    fprintf('%s: SNR %.2f dB, RMSE %.4f\n',labels{k},snrDb,rmse);
end
assert(all(isfinite(firOut)) && all(isfinite(iirOut)));
assert(mean((signals{2}-ref).^2)<mean((signals{1}-ref).^2));
assert(mean((signals{3}-ref).^2)<mean((signals{1}-ref).^2));
figure;
plot(t,clean,t,noisy,t,firOut,t,iirOut);
xlim([0.1 0.4]); grid on; xlabel('Time (s)'); ylabel('Amplitude');
legend('Clean','Noisy','FIR','IIR');
title('Time-domain comparison');
figure; hold on;
x = {clean,noisy,firOut,iirOut};
L = length(t); f = (0:L/2)*fs/L;
for k=1:4
    p = abs(fft(x{k}))/L; p = p(1:L/2+1);
    p(2:end-1) = 2*p(2:end-1);
    plot(f,20*log10(max(p,1e-12)));
end
grid on; xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)');
legend('Clean','Noisy','FIR','IIR'); title('Single-sided spectrum');
figure;
w = linspace(0,pi,1000);
Hfir = zeros(size(w));
for k=0:N-1, Hfir = Hfir+b(k+1)*exp(-1i*w*k); end
Hiir = (1-alpha)./(1-alpha*exp(-1i*w));
plot(w*fs/(2*pi),20*log10(max(abs(Hfir),1e-12)),w*fs/(2*pi),20*log10(max(abs(Hiir),1e-12)));
grid on; xlabel('Frequency (Hz)'); ylabel('Gain (dB)');
legend('FIR','IIR'); title('Filter frequency response');
