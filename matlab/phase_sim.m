function phase_sim(q_i, p_i, h, alpha, k, mehtod)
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

    %Definizione della funzione da integrare
    func = @(x) force(x, alpha, k);
    
    %Simulation Loop
    while 1
        %Integratore numerico
        for i = 1:100
            [q, p] = mehtod(q, p, h, func);
        end
        
        %Plot dello spazio delle fasi in 3 dimensioni
        subplot(3, 4, [1, 2, 3, 5, 6, 7, 9, 10, 11])
        for i = 1:n
            plot3(p(i), i, q(i), 'o', 'MarkerSize', 4, 'Color', [1, i/n, 1-i/n])
        end
        title("Spazio delle fasi")
        xlabel("Momentum");
        ylabel("Space");
        zlabel("Position")
        hold on;
        grid on;
        axis([-0.25 0.25 0 n+1 -1 1])

        %Plot di una slice
        subplot(3, 4, 8)
        i = floor(n/2);
        plot(p(i), q(i), 'o', 'MarkerSize', 2, 'Color', [1, i/n, 1-i/n])
        title("Q2")
        ylabel("Position");
        xlabel("Momentum");
        hold on;
        grid on;
        axis([-0.25 0.25 -1 1]);


        %Plot di una slice
        subplot(3, 4, 4)
        i = floor(n/4);
        plot(p(i), q(i), 'o', 'MarkerSize', 2, 'Color', [1, i/n, 1-i/n])
        title("Q1")
        ylabel("Position");
        xlabel("Momentum");
        hold on;
        grid on;
        axis([-0.25 0.25 -1 1])

        %Plot di una slice
        subplot(3, 4, 12)
        i = floor(n*3/4);
        plot(p(i), q(i), 'o', 'MarkerSize', 2, 'Color', [1, i/n, 1-i/n])
        title("Q3")
        ylabel("Position");
        xlabel("Momentum");
        hold on;
        grid on;
        axis([-0.25 0.25 -1 1])

        pause(10^-30);
    end
end
