clear, clearvars, clc, close all

s = 1:1:10;
f = arrayfun(@(x) 1-(1/x)^(1/x), s);

plot(s, f);
xlabel('s')
ylabel('1-s^{(-1/s)}')
title('p = 1-s^{(-1/s)} satisfy T(s)=n, i.e., limit of p for T(s)<n');