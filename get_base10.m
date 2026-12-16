% Converts permutation into base 10 number
function base10 = get_base10(n, perm, factorials)
    factoradic = get_factoradic(n, perm);

    base10 = sum(factoradic .* factorials);
end

% Converts permutation into factoradic
function factoradic = get_factoradic(n, perm)
    perm = perm - 1;
    factoradic = zeros(1, n - 1);
    
    for i = 1:n - 1
        p = perm(i);
        if p ~= n - 1
            if ~p
                factoradic(i) = n - i;
            else
                factoradic(i) = sum(perm(i) < perm(i:end));
            end
        end
    end
end
