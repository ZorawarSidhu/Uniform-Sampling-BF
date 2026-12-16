% Converts base 10 number or factoradic into permutation

function perm = get_permutation(k, n, factorials)
    % get factoradic if k isn't already one
    if isscalar(k)
        factoradic = get_factoradic(k, n, factorials);
    else
        factoradic = k;
    end

    choices = n:-1:1; % reverse lexographic order
    perm = zeros(1, n);
    
    for i = 1:n
        choice = factoradic(i);
        perm(i) = choices(choice);
    
        choices(choice) = [];
    end
end
