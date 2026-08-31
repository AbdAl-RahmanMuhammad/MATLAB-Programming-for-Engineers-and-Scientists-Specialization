%load gong.mat
%load splat
%load handel.mat
%sound(y, Fs)

% Load splat which adds y and Fs to the workspace
load splat
% Call echo_gen to create the new audio data
output = echo_gen(y, Fs, 0.25, 0.6);
% The time between points is 1/Fs;
dt = 1/Fs;
% Plot the original sound
hold on 
plot(0:dt:dt*(length(y)-1), y)
% Plot the new data to see visualize the echo

plot(0:dt:dt*(length(output)-1), output)
hold off
%sound (y, Fs)
sound (output, Fs) % Uncomment in MATLAB to listen to the new sound data
close all