
clc;
clear;

A = [1 1 0;
     1 0 1;
     0 1 1];

n = size(A,1);
tol = 1e-6;

for k = 1:1000

    Q = zeros(n,n);
    R = zeros(n,n);

    % Gram-Schmidt process
    for j = 1:n
        v = A(:,j);

        for i = 1:j-1
            R(i,j) = Q(:,i)'*v;
            v = v - R(i,j)*Q(:,i);
        end

        R(j,j) = norm(v);
        Q(:,j) = v/R(j,j);
    end

    Anew = R*Q;

    if norm(Anew-A) < tol
        A = Anew;
        break;
    end

    A = Anew;
end
disp('Eigenvalues:');
disp(diag(A));
%%

A = [1 1 0;
    1 0 1;
    0 1 1];

tol = 1e-6;
maxit = 100;

for k = 1:maxit

    [Q,R] = qr(A);

    Anew = R*Q;
end

    eigenvalues=diag(Anew);

disp('Final Matrix:');
disp(Anew);

disp('Eigenvalues:');
disp(diag(A));
