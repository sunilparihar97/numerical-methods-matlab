# Numerical Methods in MATLAB

A collection of MATLAB implementations of classical numerical methods, written for teaching and research in numerical analysis and numerical linear algebra.

**Author:** Suneel Kumar, PhD Scholar, Thapar Institute of Engineering and Technology

## Contents

### Root finding — [`root-finding`](root-finding)

| Method | File | Description |
| :--- | :--- | :--- |
| Interval search | [`ivt.m`](root-finding/ivt.m) | Finds an interval containing a root by checking for a sign change (Intermediate Value Theorem) |
| Bisection method | [`bisection.m`](root-finding/bisection.m) | Repeatedly halves an interval `[a, b]` with `f(a)·f(b) < 0` and prints an iteration table |
| Fixed-point iteration | [`fixed_point.m`](root-finding/fixed_point.m) | Solves `x = g(x)` by iterating `x_{k+1} = g(x_k)` |
| Newton–Raphson method | [`newton_raphson.m`](root-finding/newton_raphson.m) | Finds a root of `f(x) = 0` using the derivative `f'(x)` |
| Newton's method for systems | [`newton_system.m`](root-finding/newton_system.m) | Solves a system of nonlinear equations `F(x) = 0` using the Jacobian matrix |

### Linear systems — [`linear-systems`](linear-systems)

| Method | File | Description |
| :--- | :--- | :--- |
| Gaussian elimination | [`gauss_elimination.m`](linear-systems/gauss_elimination.m) | Direct solution of `Ax = b` by forward elimination and back substitution |
| Gauss–Seidel method | [`gauss_seidel.m`](linear-systems/gauss_seidel.m) | Iterative solution of `Ax = b`, using each updated value immediately |

### Interpolation — [`interpolation`](interpolation)

| Method | File | Description |
| :--- | :--- | :--- |
| Lagrange interpolation | [`lagrange_interpolation.m`](interpolation/lagrange_interpolation.m) | Evaluates the Lagrange interpolating polynomial at a given point |
| Newton's divided differences | [`newton_divided_difference.m`](interpolation/newton_divided_difference.m) | Builds the divided-difference table and evaluates Newton's interpolating polynomial |

### Curve fitting — [`curve-fitting`](curve-fitting)

| Method | File | Description |
| :--- | :--- | :--- |
| Least-squares straight line | [`least_squares_line.m`](curve-fitting/least_squares_line.m) | Fits `y = a + bx` to data by least squares and predicts a new value |

### Eigenvalues — [`eigenvalues`](eigenvalues)

| Method | File | Description |
| :--- | :--- | :--- |
| Power method | [`power_method.m`](eigenvalues/power_method.m) | Estimates the dominant eigenvalue and its eigenvector |
| QR algorithm | [`qr_algorithm.m`](eigenvalues/qr_algorithm.m) | Computes all eigenvalues by repeated QR factorization (Gram–Schmidt and built-in `qr`) |

### Numerical integration — [`numerical-integration`](numerical-integration)

| Method | File | Description |
| :--- | :--- | :--- |
| Trapezoidal and Simpson's 1/3 rules | [`trapezoidal_simpson.m`](numerical-integration/trapezoidal_simpson.m) | Composite trapezoidal and Simpson's 1/3 rules, with error against a reference value |

## Running the code

Each file is a standalone MATLAB script.

1. Open the file in MATLAB.
2. Click **Run**.
3. To solve a different problem, edit the function, matrix or data defined at the top of the script.

`lagrange_interpolation.m` and `newton_divided_difference.m` ask for the interpolation point in the Command Window when they run.

## Notes

- These scripts are written for learning, so each one shows the algorithm step by step instead of relying on MATLAB's built-in solvers.
- `gauss_elimination.m` does not use pivoting, so every pivot `A(k,k)` must be non-zero during elimination.

## License

This project is licensed under the [MIT License](LICENSE).
