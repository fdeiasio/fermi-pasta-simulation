function a = force(q, alpha, k)
    %q:     Vettore posizioni
    %alpha: Costante di non linearità
    %k:     Coefficente elastico

    n = length(q);

    a(1) = 0;
    a(n) = 0;
    
    for i = 2:n-1
        d_succ = q(i+1) - q(i);
        d_prec = q(i) - q(i-1);
        
        a(i) = k*(d_succ - d_prec) + alpha*(d_succ^2 - d_prec^2);
    end
end