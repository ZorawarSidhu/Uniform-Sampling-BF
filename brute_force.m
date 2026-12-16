% Finds the permutation with lowest fill-in by uniformly sampling in a
% diminishing (in size) box inside the permutation space

% randomly generated non-symmetric n x n matrix
n = 11;
A = sprand(n, n, 0.3);

s = 100; % sample count for each cell
box_tol = 3; % number of boxes to look at in tests
tests = n; % test number in brute force

% uniform sampling brute force
[rperm, cperm, fill_in] = uniform_bf(n, A, s, tests, box_tol);

A_opt = A(rperm, cperm);
figure; spy(A_opt)
title("BF perm matrix, fill-in: " + fill_in)
