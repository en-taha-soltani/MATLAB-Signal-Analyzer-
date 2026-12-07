clc
clear
close all

fs = 1000;
duration = 1;
t = 0:1/fs:duration-1/fs;

disp('MATLAB SIGNAL ANALYZER')
disp('1. Sine')
disp('2. Cosine')
disp('3. Square')
disp('4. Triangle')

choice = input('Select signal type: ');
A = input('Enter amplitude: ');
f = input('Enter frequency (Hz): ');

if A <= 0 || f <= 0 || f >= fs/2
    disp('Amplitude and frequency must be positive, and frequency must be below Nyquist frequency.')
    return
end

if choice == 1
    x = generate_signal(1,A,f,t);
    signal_name = 'Sine';
elseif choice == 2
    x = generate_signal(2,A,f,t);
    signal_name = 'Cosine';
elseif choice == 3
    x = generate_signal(3,A,f,t);
    signal_name = 'Square';
elseif choice == 4
    x = generate_signal(4,A,f,t);
    signal_name = 'Triangle';
else
    disp('Invalid choice')
    return
end

signal_mean = mean(x);
signal_power = mean(x.^2);
signal_max = max(x);
signal_min = min(x);
signal_rms = sqrt(signal_power);

disp(' ')
disp('SIGNAL ANALYSIS')
disp(['Signal type: ',signal_name])
disp(['Amplitude: ',num2str(A)])
disp(['Frequency: ',num2str(f),' Hz'])
disp(['Period: ',num2str(1/f),' seconds'])
disp(['Mean: ',num2str(signal_mean)])
disp(['Power: ',num2str(signal_power)])
disp(['RMS: ',num2str(signal_rms)])
disp(['Maximum value: ',num2str(signal_max)])
disp(['Minimum value: ',num2str(signal_min)])

N = length(x);
X = fft(x);
P2 = abs(X/N);
P1 = P2(1:floor(N/2)+1);
P1(2:end-1) = 2*P1(2:end-1);
frequency = fs*(0:floor(N/2))/N;

figure
plot(t,x,'LineWidth',1.5)
xlabel('Time (seconds)')
ylabel('Amplitude')
title([signal_name,' Signal - Time Domain'])
grid on

figure
plot(frequency,P1,'LineWidth',1.5)
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title([signal_name,' Signal - Frequency Domain'])
grid on

save('signal_results.mat','x','t','frequency','P1','signal_mean','signal_power','signal_rms')
