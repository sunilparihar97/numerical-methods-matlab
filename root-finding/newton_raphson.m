clc;
clear;
f  = @(x) x^2-5*x+4;
df = @(x) 2*x-5;
x0 = 4.25;
tol = 1e-10;
maxit = 1000;

for k = 1:maxit

    x1 = x0 - f(x0)/df(x0);
    fprintf('%d\t %.10f\t %.10e\n', k, x1, f(x1));
    if abs(x1 - x0) < tol || abs(f(x1))<tol
        break;
    end
    x0 = x1;
end

fprintf('\nApproximate root = %.12f\n', x1);
fprintf('Iterations = %d\n', k);

