function sim(q_i, p_i, h, alpha, k, m, mehtod)
    %q_i:   Posizioni Iniziali
    %p_i:   Momenti Iniziali
    %h:     Step size
    %alpha: Coeficente di non linearità
    %k:     Costante elastica
    %method:Metodo di integrazione numerica

    n = length(q_i);

    %Condizioni iniziali
    q = q_i;
    p = p_i;
    t = 1;
    H(1) = hamiltonian(q, p, k, alpha);

    %Definizione della funzione da integrare
    func = @(x) force(x, alpha, k);
    
    %Simulation Loop
    while 1
        %Integratore numerico
        for i = 1:100
            [q, p] = mehtod(q, p, h, func);
        end
        
        %Aggiorno i valori
        t = t + 1;
        H(t) = hamiltonian(q, p, k, alpha);
        Q = dft(q, m);
            
        %Plot della simulazione
        subplot(2, 3, [1, 2, 4, 5]);
        plot(0:n-1, q);
        title("Simulazione")
        axis([0 n-1 -1 1]);
        
        %Plot dell'Energia
        subplot(2, 3, 3);
        plot(1:t, H);
        title("Hamiltoniana")
        ylabel("Energia");
        xlabel("Numero Iterazioni")

        %Plot nello spazio delle fasi
        subplot(2, 3, 6);
        stem(abs(Q));
        axis([0 m+1 0 0.3])
        title("Spazio di Fourier")
        ylabel("Ampiezza")
        xlabel("Frequenza")

        pause(10^-30);
    end
end
