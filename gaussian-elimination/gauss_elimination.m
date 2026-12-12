function x = gauss_elimination(A, b)
%GAUSS_ELIMINATION Solve the linear system A*x = b by Gaussian elimination
%   with partial pivoting and back substitution.
%
%   x = GAUSS_ELIMINATION(A, b) returns the solution of the n-by-n system
%   A*x = b, where A is a square, non-singular matrix and b is a column
%   vector of length n.
%
%   Partial pivoting swaps rows so that the largest available pivot (in
%   absolute value) is used at each step. This avoids division by zero
%   and reduces the growth of round-off error.
%
%   Example:
%       A = [2 1 -3; -3 -1 2; -2 1 2];
%       b = [8; -11; -3];
%       x = gauss_elimination(A, b)
%
%   Author: Suneel Kumar, Thapar Institute of Engineering and Technology

    [n, m] = size(A);
    if n ~= m
        error('gauss_elimination:notSquare', 'Matrix A must be square.');
    end
    b = b(:);
    if length(b) ~= n
        error('gauss_elimination:sizeMismatch', ...
              'Length of b must equal the number of rows of A.');
    end

    % Forward elimination with partial pivoting
    for k = 1:n-1
        % Choose the row with the largest pivot in column k
        [~, p] = max(abs(A(k:n, k)));
        p = p + k - 1;
        if A(p, k) == 0
            error('gauss_elimination:singular', 'Matrix A is singular.');
        end
        if p ~= k
            A([k p], :) = A([p k], :);
            b([k p])    = b([p k]);
        end

        % Eliminate entries below the pivot
        for i = k+1:n
            factor    = A(i, k) / A(k, k);
            A(i, k:n) = A(i, k:n) - factor * A(k, k:n);
            b(i)      = b(i) - factor * b(k);
        end
    end

    if A(n, n) == 0
        error('gauss_elimination:singular', 'Matrix A is singular.');
    end

    % Back substitution
    x = zeros(n, 1);
    x(n) = b(n) / A(n, n);
    for i = n-1:-1:1
        x(i) = (b(i) - A(i, i+1:n) * x(i+1:n)) / A(i, i);
    end
end
