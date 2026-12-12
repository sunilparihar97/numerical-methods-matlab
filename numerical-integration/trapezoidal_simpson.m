
clear;
clc;

% Input
f = @(x) (cos(x))^2;
a = -0.25;
b = 0.25;
N = 4;

% Step size
h = (b - a) / N;


%% Composite Trapezoidal Rule

sum_trap = 0;

for i = 1:N-1
    
    x = a + h*i;
    
    sum_trap = sum_trap + 2*f(x);
    
end

sum_trap = sum_trap + f(a) + f(b);

I_trap = sum_trap * h/2;


%% Composite Simpson's 1/3 Rule

if mod(N,2) ~= 0
    error('N must be even for Simpson''s 1/3 Rule.');
end

sum_simp = 0;

for i = 1:N-1
    
    x = a + h*i;
    
    if mod(i,2) == 0
        sum_simp = sum_simp + 2*f(x);
    else
        sum_simp = sum_simp + 4*f(x);
    end
    
end

sum_simp = sum_simp + f(a) + f(b);

I_simp = sum_simp * h/3;

I_exact = atan(b) - atan(a);

%% Display Results
fprintf('exact = %.10f\n', I_exact);
fprintf('Composite Trapezoidal Rule = %.10f\n', I_trap);
fprintf('Trape_error = %.10f\n', abs(I_trap-I_exact))
fprintf('Composite Simpson 1/3 Rule = %.10f\n', I_simp);
fprintf('simp_error = %.10f\n', abs(I_simp-I_exact))