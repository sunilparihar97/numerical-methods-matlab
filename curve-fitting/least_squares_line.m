clc;
clear all;
x = [2 3 4 5];
y = [27.8 62.1 110 161];

n = length(x);

Sx = sum(x);
Sy = sum(y);
Sxy = sum(x .* y);
Sx2 = sum(x.^2);

B = (n*Sxy - Sx*Sy)/(n*Sx2 - Sx^2);
A = (Sy - B*Sx)/n;

fprintf('a = %.4f\n', A);
fprintf('b = %.4f\n', B);

x1 = 8;
y1 = A + B*x1;

fprintf('Value of y at x = 8 is %.4f\n', y1);