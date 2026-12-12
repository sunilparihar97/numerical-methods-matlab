
clc;
clear;

A = [4 -1 0;
    -2 4 -1;
    3 -1 2];

x = [1; 1; 1];
tol = 1e-4;
maxit = 5;
Kold = 0;

for k = 1:maxit
    y = A*x;
    K = max(abs(y));

    xnew = y/K;
    if abs(K-Kold) < tol
        x = xnew;
        Kold = K;
        break;
    end

    x = xnew;
    Kold = K;
end

disp('Largest eigenvalue:');
disp(K);

disp('Corresponding eigenvector:');
disp(x);
