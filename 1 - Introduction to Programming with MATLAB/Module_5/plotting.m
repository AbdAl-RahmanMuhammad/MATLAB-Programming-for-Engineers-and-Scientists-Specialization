%% To Creat a figure
figure %1
%% if you repeat it again will creat another figure
figure %2
figure %3
%% to select the figure in which you'll plot
figure(figure_number)
%% to close one of them 
figure_number = 3;
close(figure_number)
%%
close all 
%% plot : use doc plot for more info.
x1 = sind(1:359);
y1 = cosd(1:359);
x2 = tand(1:359);
y2 = secd(1:359);
plot(x1,y1,'r',x2,y2,'k :') 
% r > red , k > black , : > dotted
% read about linespec
%%
plot(x1) % plots x1 to implicit range from (1 > length(x1))
%% hold on/off 

% When you plot on th same fiure not in new figure
% Steps 
hold on
plot(x1,y2)
plot(y2, x2)
hold off
% but if you did not use "hold", and pressed plot 
% it will over write what you have plotted 
plot(y2, x2)
%% axis : to set the wanted range to view your plot 
xmin = -10;
xmax = 10;
ymin = -15;
ymax = 15;
axis([xmin, xmax, ymin, ymax]) %note argument is one vector
%% grid on
grid on
%% grid off
grid off
%% "legend" to name the plot  
legend('current vs time')
% Notes
% you can drag the legend in the figure 
% double click and change it on the figure
%% if you have second plot 
hold on
plot(x1)
plot(y1)
hold off
legend('current vs time', 'voltage vs time')

%% title and labels
title('Insha''Allah, you''ll achieve your Dreams :D')
xlabel('time')
ylabel('signal')