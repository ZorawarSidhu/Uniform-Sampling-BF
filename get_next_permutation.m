% Finds permutation at index k from permutation p

function p_next = get_next_permutation(n, k, p_id, p, p_factoradic, factorials)
    if p_id ~= k
        k_factoradic = get_factoradic(k, n, factorials);
        
        % index of where permutations start to differ
        q = find(p_factoradic ~= k_factoradic, 1, "first");
        
        % get permutation of remainder from k's factoradic
        labels = sort(p(q:end));
        p_rem = get_permutation(k_factoradic(q:end), n - q + 1, ...
            factorials(q + 1:end));
    
        p_next = [p(1:q - 1), labels(p_rem)];
    else
        p_next = p;
    end
end
