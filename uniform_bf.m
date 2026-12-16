% Finds the optimal permutation by measuring fill-in of uniformly sampled
% permutations

function [rperm, cperm, mf] = uniform_bf(n, A, s, tests, box_tol)
    S = sparse(A);

    % descending list of factorials
    factorials = factorial(n - 1:-1:1);

    box_u = [1, 1]; % box starting coords

    z = floor(sqrt(s)); % sample grid length

    % global min fill-in's permutation cell id and fill-in number
    min_fill_in = Inf(1, 3);

    % finding cells with smallest average fill-ins
    for t = 1:tests
        k = factorial(n - t);

        [box_c, ~] = size(box_u); % number of current boxes

        % ranges + fill-ins for sample coords
        if k <= z
            space = 0:k - 1;
            fill_ins = zeros(k);
        else
            space = floor(linspace(0, k - 1, z));
            fill_ins = zeros(z);
        end

        % average fill-ins for all cells
        grid_num = (n - t + 1) ^ 2;
        cell_avg_fill = zeros(1, box_c * grid_num);

        % coords for all cells
        cells_u = zeros(box_c * grid_num, 2);

        % loop through boxes
        for b = 1:box_c
            % current box's starting coords
            curr_box_u = box_u(b, :);

            % average cell fill-ins for current box
            curr_avg_fill = zeros(n - t + 1);

            for i = 1:(n - t + 1)
                for j = 1:(n - t + 1)
                    % cell's starting coords in current box
                    u = [curr_box_u(1) + k * (i - 1), curr_box_u(2) + ...
                        k * (j - 1)];

                    cells_u((b - 1) * grid_num + (n - t + 1) * ...
                        (i - 1) + j, :) = u;

                    % sample x, y coords
                    u_x = u(1) + space - 1;
                    u_y = u(2) + space - 1;

                    % permutation of first x sample
                    p_x_1 = get_permutation(u_x(1), n, factorials);

                    % factoradic of first x sample
                    f_x_1 = get_factoradic(u_x(1), n, factorials);

                    % permutation of first y sample
                    p_y_1 = get_permutation(u_y(1), n, factorials);

                    % factoradic of first y sample
                    f_y_1 = get_factoradic(u_y(1), n, factorials);

                    % fill-ins for each sample
                    for x_id = 1:length(u_x)
                        x = u_x(x_id);

                        % permutation of next x sample
                        p_x = get_next_permutation(n, x, u_x(1), p_x_1, ...
                            f_x_1, factorials);

                        for y_id = 1:length(u_y)
                            y = u_y(y_id);

                            % permutation of next y sample
                            p_y = get_next_permutation(n, y, u_y(1), ...
                                p_y_1, f_y_1, factorials);

                            % reorder S
                            Sp = S(p_x, p_y);

                            % fill-in
                            [L, U] = lu(Sp, 0);
                            fill_in = nnz(L) + nnz(U) - n - nnz(S);

                            % done if permutation with 0 fill-in found
                            if ~fill_in
                                rperm = p_x;
                                cperm = p_y;
                                mf = 0;
                                return
                            % updating global minimum fill-in
                            elseif fill_in < min_fill_in(3)
                                min_fill_in = [x, y, fill_in];
                            end

                            fill_ins(x_id, y_id) = fill_in;
                        end
                    end

                    % average sample fill-in of transpose of cell
                    curr_avg_fill(j, i) = mean(fill_ins, "all");
                end
            end

            start = (b - 1) * grid_num + 1;
            cell_avg_fill(start:(start + grid_num - 1)) = ...
                curr_avg_fill(:);
        end

        % cell ordering by lowest average fill-in
        [~, ord] = sort(cell_avg_fill);

        % apply ordering to cell locations
        ord_cells_u = cells_u(ord, :);

        % use best cells for next step
        box_u = head(ord_cells_u, box_tol);
    end

    rperm = get_permutation(min_fill_in(1), n, factorials);
    cperm = get_permutation(min_fill_in(2), n, factorials);
    mf = min_fill_in(3);
end
