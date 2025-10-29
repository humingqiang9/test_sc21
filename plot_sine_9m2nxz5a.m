% MATLAB script to plot a sine wave
% This script generates and plots a sine wave from 0 to 2*pi

% Define the x-axis values
x = linspace(0, 2*pi, 1000);

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add labels and title
xlabel('x (radians)');
ylabel('sin(x)');
title('Sine Wave');

% Add grid for better visualization
grid on;

% Set axis limits
xlim([0, 2*pi]);
ylim([-1.2, 1.2]);

% Add x-axis ticks at multiples of pi/2
xticks([0, pi/2, pi, 3*pi/2, 2*pi]);
xticklabels({'0', '\pi/2', '\pi', '3\pi/2', '2\pi'});

% Display the plot
disp('Sine wave plotted successfully!');