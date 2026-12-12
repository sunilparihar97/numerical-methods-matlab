% EXAMPLE_GAUSS  Solve a 3-by-3 linear system with gauss_elimination
% and compare the result with MATLAB's built-in solver.

A = [ 2  1 -3;
     -3 -1  2;
     -2  1  2];
b = [8; -11; -3];

x = gauss_elimination(A, b);

disp('Solution x:');
disp(x);

% Check the result
fprintf('Residual norm ||A*x - b|| = %.2e\n', norm(A*x - b));
fprintf('Difference from A\\b      = %.2e\n', norm(x - A\b));
