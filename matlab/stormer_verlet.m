function [q_f, p_f] = stormer_verlet(q_i, p_i, h, func)
    %q_f:   Vettore delle posizioni finali
    %p_f:   Vettore dei momenti finali

    %q_i:   Vettore delle posizioni iniziali
    %p_i:   Vettore dei momenti iniziali
    %h:     Step size
    %func:  Accelerazione
    
    half_step = p_i + h/2 * func(q_i);
    q_f = q_i + h * half_step;
    p_f = half_step + h/2 * func(q_f);
end