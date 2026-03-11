function energy_sim(q_i, p_i, h, alpha, k, mehtod)
    %q_i:   Posizioni Iniziali
    %p_i:   Momenti Iniziali
    %h:     Step size
    %alpha: Coeficente di non linearità
    %k:     Costante elastica
    %method:Metodo di Integrazione

    n = length(q_i);
    m = 3;

    %Condizioni iniziali
    q = q_i;
    p = p_i;
    t = 1;

    %Definizione funzione
    func = @(x) force(x, alpha, k);
    
    %Simulation Loop
    while 1
        %Integratore numerico
        for i = 1:100
            [q, p] = mehtod(q, p, h, func);
        end
        
        %Aggiorno i valori dell'energia
        t = t + 1;
        Q = dft(q, m);
        P = dft(p, m);
        
        for k = 1:m
            E(k) = abs(P(k))^2 + 4*sin(pi*k / (2*n + 2))^2 * abs(Q(k))^2;
            E(k) = 1/2 * E(k);
        end
        
        first_mode(t) = E(1);
        second_mode(t) = E(2);
        third_mode(t) = E(3);

        plot(1:t, first_mode, Color=[0 0 1]);
        plot(1:t, second_mode, Color=[1 0 0]);
        plot(1:t, third_mode, Color=[0 1 0]);
        hold on;

        pause(10^-18);
    end
end
