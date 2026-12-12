clc;
clear;
%% 1st approach
A = [8 2 -3; 1 5 1; 2 -5 8];
b = [-13; 12; 12];

x = [1; 1; 1];
tol = 1e-6;
N = 100;
n = 3;

for k = 1:N
    x0 = x;

    for i = 1:n
        s = 0;

        for j = 1:n
            if j ~= i
                s = s + A(i,j)*x(j);
            end
        end

        x(i) = (b(i)-s)/A(i,i);
    end

    if max(abs(x-x0)) < tol
        break;
    end
end

disp('Solution:');
disp(x);

%% 2nd approach
A = [4, 1; 1, 3];
b = [7; 5];
x = [0; 0];        % Initial guess
tol = 1e-6;
for k = 1:100
    x_old = x;
    x(1) = (b(1) - A(1,2)*x(2)) / A(1,1);
    x(2) = (b(2) - A(2,1)*x(1)) / A(2,2);
    if norm(x - x_old) < tol
        break;
    end
end
disp('Solution:');
disp(x);
