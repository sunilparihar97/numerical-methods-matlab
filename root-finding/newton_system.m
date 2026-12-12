clc
clear all

F = @(x) [x(1)^2 + x(2)^2 - 4;
          x(1) - x(2)];

J = @(x) [2*x(1), 2*x(2);
          1, -1];

x0 = [1; 1];
tol = 1e-6;
i = 1;

while i < 30

    x1 = x0 - inv(J(x0))*F(x0);

    if norm(x1 - x0) < tol || norm(x1 - x0)/norm(x1) < tol
        break;
    end

    i = i + 1;
    x0 = x1;
end

fprintf('Approximate root = [%.12f, %.12f]\n', x1(1), x1(2));
fprintf('Iterations = %d\n', i);