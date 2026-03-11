function [q_f, p_f] = eulero_esp(q_i, p_i, h, func)
    %q_f:   Vettore delle posizioni finali
    %p_f:   Vettore dei momenti finali

    %q_i:   Vettore delle posizioni iniziali
    %p_i:   Vettore dei momenti iniziali
    %h:     Step size
    %func:   Funzione da approssimare
    
    q_f = q_i + h * p_i;
    p_f = p_i + h * func(q_i);
end