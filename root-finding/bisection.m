clc;
clear;
f = @(x) x^3 - x -2;
a = 1;
b = 2;
tol = 1e-6;
maxit = 100;
if f(a)*f(b) > 0
    disp('Invalid interval. f(a) and f(b) must have opposite signs.');
else
    fprintf('Iter\t a\t\t b\t\t c\t\t f(c)\n');
    for k = 1:maxit
        c = (a + b)/2;
        fprintf('%d\t %.6f\t %.6f\t %.6f\t %.6e\n', k,a,b,c,f(c));
        if abs(f(c)) < tol || (b-a)/2 < tol
            break;
        end

        if f(a)*f(c) < 0
            b = c;
        else
            a = c;
        end
    end

    fprintf('\nApproximate root = %.10f\n', c);
    fprintf('Number of iterations = %d\n', k);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


f = @(x) x^3 - x -2;
a = 1;
b = 2;
tol = 1e-6;
maxit = 100;

while abs(b-a) < tol
    c=(a+b)/2;
    fprintf('%f %f %f %f \r',a,c,b,b-a);
    if f(c) == 0
        break;
    elseif (f(a))*(f(c))<0
        b=c;
    else
        a=c;
    end
end

root = (a+b)/2;
fprintf('Approximate root = %f\n', root);
