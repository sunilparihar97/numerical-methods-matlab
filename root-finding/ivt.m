clc;
clear;

f = @(x) x^2 - 5*x + 6;

a = -10;
h = 0.3;     

while a < 10
    b = a + h;

    if f(a) * f(b) < 0
        fprintf('Valid interval: [%.2f, %.2f]\n', a, b);
        break;
    end

    a = b;
end

if a >= 10
    disp('No valid interval found.');
end