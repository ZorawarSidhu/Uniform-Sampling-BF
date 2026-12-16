% Compare fill-ins to permutation indexes

rng(1) % reproducibility

n = 6; % square matrix dimensions
density = 1 / 3; % density of generated matrix

% generate random n x n matrix with density
A = sprand(n, n, density);

p = perms(1:n); % all permutations

k = factorial(n);

fill_ins = zeros(k); % fill-in for each permutation

% brute force
for i = 1:k
    % reorder A
    p_i = p(i, :);
    A_i = A(p_i, :);

    fill_ins_i = zeros(1, k);

    for j = 1:k
        p_j = p(j, :);
        A_perm = A_i(:, p_j);

        % fill-in
        % second input stops lu() from pivoting matrix when performing LU
        [L, U] = lu(A_perm, 0);
        fill_in = nnz(L) + nnz(U) - n - nnz(A_perm);

        fill_ins_i(j) = fill_in;
    end

    fill_ins(i, :) = fill_ins_i;
end

% heatmap of fill-ins
figure
h = heatmap(fill_ins, GridVisible = "off", Colormap = parula, ...
    CellLabelColor = "none", FontSize = 20);
s = struct(h);
s.XAxis.Visible = "off";
s.YAxis.Visible = "off";
title("Fill-ins from permutation index")

% heatmap of of fill-ins for smaller box
figure
k = factorial(n - 1);
h = heatmap(fill_ins(1:k, 1:k), GridVisible = "off", Colormap = parula, ...
    CellLabelColor = "none", FontSize = 20);
s = struct(h);
s.XAxis.Visible = "off";
s.YAxis.Visible = "off";
title("Fill-ins from permutation index")
