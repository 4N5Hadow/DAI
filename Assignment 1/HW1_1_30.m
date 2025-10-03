clear, clearvars, clc, close all

x = -3:0.02:3;
y = 6.5*sin(x.*2.1 + pi/3);

f = int16(length(y)*0.3);

z_indices = randperm(length(y), f);
noise = 100 + 20*rand(1,f);
z = y;
z(z_indices) = z(z_indices) + noise;

y_median = movapply(z, 17, @median);
y_mean = movapply(z, 17, @mean);
y_quartile = movapply(z, 17, @prctile, 25);

figure(1)
plot(x, y, 'DisplayName', 'Original Wave', 'Color', [1.0 1.0 0.0]);
hold on
plot(x, z, 'DisplayName', 'Curropted Wave', 'Color', [0.7 0.7 0.7 0.5]);
hold on
plot(x, y_median, 'DisplayName', 'Median Filtered', 'Color', [0 0.45 0.74]);
hold on
plot(x, y_mean, 'DisplayName', 'Mean Filtered', 'Color', [0.85 0.33 0.1]);
hold on
plot(x, y_quartile, 'DisplayName', 'Quartile Filtered', 'Color', [0.47 0.67 0.19]);
title('30% noise')
legend

error_median = sum((y-y_median).^2)/sum(y.^2)
error_mean = sum((y-y_mean).^2)/sum(y.^2)
error_quartile = sum((y-y_quartile).^2)/sum(y.^2)

function value = movapply(x, k, func, p)
    narginchk(3,4);

    value = zeros(size(x));
    n = numel(x);

    for i = 1:n
        if mod(k,2)==1
            left = i - (k-1)/2;
            right = i + (k-1)/2;
        else
            left = i - k/2;
            right = i + k/2 - 1;
        end

        low = max(1,left);
        high = min(right,n);

        window = x(low:high);
        
        if (nargin == 3)
            value(i) = func(window);
        end
        if (nargin == 4)
            value(i) = func(window, p);
        end
    end
end