function Q = dft(q, m)
    %q:     Posizione nello spazio canonico
    %m:     Numero di modalità nel dominio delle frequenze
    N = length(q);

    for k = 1:m
        Q(k) = 0;
        for j = 1:N
            Q(k) = Q(k) + q(j) * exp(-1i*2*pi*k*j/N);
        end
        Q(k) = Q(k)/N;
    end
end
