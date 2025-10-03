clear, clearvars, clc, close all

n = 1000;
pList = [1e-4, 5e-4, 0.001, 0.005, 0.01, 0.02, 0.05, 0.08, 0.1, 0.2];

E1 = zeros(size(pList));
E2 = zeros(size(pList));

% Saving values of s,T1, and pi used for that optimal result
s_used  = zeros(size(pList));
T1_used  = zeros(size(pList));
pi_used = zeros(size(pList));

for k = 1:numel(pList)
    p  = pList(k);

    % Method - 1
    % Expected Tests = n/s + n*(1-(1-p)^s))
    s = min(max(1, round(1/sqrt(p))), n); % integral group size not exceeding n
    s_used(k) = s;
    E1(k) = n/s + n*(1 - (1 - p)^s);

    % Method - 2
    % Expected Tests = T1 + n*p + n*(1-p)*((1-a)^T1)
    pi_used(k) = 1/(n*p + 1);
    a = (((n*p)/(n*p+1))^(n*p) / (n*p+1));
    Treal    = log( (n - n*p) * (-log(1-a)) ) / (-log(1-a));
    T1 = [floor(Treal) ceil(Treal)];
    [E2(k), idx] = min([(T1(1) + n*p + n * (1-p) * ((1-a).^T1(1))) (T1(2) + n*p + (n - n*p) * ((1-a).^T1(2)))]);
    T1_used(k) = T1(idx);
end

figure; hold on; box on;
set(gca, 'XScale', 'log');
plot(pList, E1, '-o', 'LineWidth', 1.5, 'DisplayName', 'Method 1');
plot(pList, E2, '-s', 'LineWidth', 1.5, 'DisplayName', 'Method 2');
yline(n, '--', 'n (no pooling)', 'DisplayName', 'Ref');
ylim([0 1050]);
xlabel('p');
ylabel('Expected number of tests');
title(sprintf('n = %d: Expected tests vs p (logarithmic scale)', n));
legend('Location','best');
grid on;