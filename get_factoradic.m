% Converts base 10 number into factoradic 

function factoradic = get_factoradic(k, n, factorials)
    % MATLAB uses 1 as first index, factoradic's indexes are one extra
    factoradic = ones(1, n);
    
    for i = 1:n - 1
        f = factorials(i);
    
        if f <= k
            idx = fix(k / f);
            factoradic(i) = idx + 1;
    
            k = k - idx * f;

            % done if k is 0
            if ~k
                return
            end
        end
    end
end
