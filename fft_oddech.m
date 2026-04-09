[y, fs] = audioread('oddech.wav');

if size(y, 2) > 1
    y = y(:, 1);
end

y = y - mean(y); 

N = length(y);
t = (0 : N-1) / fs;

Y_fft = abs(fft(y)) / N;

f = fs * (0 : floor(N/2)) / N;
amp1 = Y_fft(1 : floor(N/2) + 1);

amp1(2:end-1) = 2 * amp1(2:end-1);

amp1(f < 20) = 0;

figure(1)
subplot(2, 1, 1)
plot(t, y);
title('sygnał oryginalny (bez składowej stałej)');
xlabel('Czas [s]');

subplot(2, 1, 2)
plot(f, amp1);
title('widmo dźwięku');
xlabel('Częstotliwość [Hz]');