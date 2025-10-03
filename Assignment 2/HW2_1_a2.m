clear, clearvars, clc, close all

sVals = [2 3 4 5 8 10 20 50 100];
Tn = @(p,s) 1./s + 1 - (1 - p).^s;

figure; hold on; box on;

for s = sVals
    % limiting p where T(S)/n hits 1: (1 - p)^s = 1/s  ->  p* = 1 - (1/s)^(1/s)
    plimit = 1 - (1/s)^(1/s);
    p = linspace(0, plimit - 1e-6, 500);
    y = Tn(p, s);

    plot(p, y, 'LineWidth', 1.5, 'DisplayName', sprintf('s = %d', s));
end

yline(1, '--', 'DisplayName', 'Ref'); % reference line

xlabel('p');
ylabel('T(S)/n');
title('T(S)/n = 1/s + 1 - (1 - p)^s');
ylim([0, 1.05]);
legend('Location','southeast');
grid on;
