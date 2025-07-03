function H = hamiltonian(q, p, alpha, k)
    n = length(q); 
    
    %Energia Cinetica
    T = 0;
    for i = 1:n
        T = T + 1/2 * p(i)^2;
    end

    %Energia Potenziale
    U = 0;
    for i = 1:n-1
        d = q(i+1) - q(i);
        U = U + 1/2 * k * d^2 + 1/3 * alpha * d^3;
    end
    
    %Hamiltoniana
    H = T + U;
end

