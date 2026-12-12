# Numerical Methods in MATLAB

A collection of MATLAB implementations of classical numerical methods, written for teaching and research in numerical analysis and numerical linear algebra.

**Author:** Suneel Kumar, PhD Scholar, Thapar Institute of Engineering and Technology

## Contents

| Method | Folder | Description |
| :--- | :--- | :--- |
| Gaussian elimination | [`gaussian-elimination`](gaussian-elimination) | Solves `A*x = b` using forward elimination and back substitution |

More methods will be added over time.

## Gaussian Elimination

### Method

To solve the linear system **Ax = b**, the method has two stages:

1. **Forward elimination.** The entries below the diagonal are eliminated column by column, reducing the matrix to upper triangular form.
2. **Back substitution.** The unknowns are found from the last equation upward.

### Example

The script solves the system

```
 2x₁ +  x₂ - 3x₃ =   8
-3x₁ -  x₂ + 2x₃ = -11
-2x₁ +  x₂ + 2x₃ =  -3
```

Output:

```
Solution:
    2.8889
    2.5556
    0.1111
```

The exact solution is x = (26/9, 23/9, 1/9).

### Running the code

Open `gaussian-elimination/gauss_elimination.m` in MATLAB and click **Run**. To solve a different system, change `A` and `b` at the top of the script.

**Note:** this version does not use pivoting, so every pivot `A(k,k)` must be non-zero during elimination.
