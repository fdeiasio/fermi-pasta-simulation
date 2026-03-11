function [q_f, p_f] = runge_kutta(q_i, p_i, h, func)
    %q_f:   Vettore delle posizioni finali
    %p_f:   Vettore dei momenti finali

    %q_i:   Vettore delle posizioni iniziali
    %p_i:   Vettore dei momenti iniziali
    %h:     Step size
    %func:  Accelerazione
    
    k1_q = h * p_i;                
    k1_p = h * func(q_i);             
    
    k2_q = h * (p_i + 0.5 * k1_p);
    k2_p = h * func(q_i + 0.5 * k1_q);
    
    k3_q = h * (p_i + 0.5 * k2_p);
    k3_p = h * func(q_i + 0.5 * k2_q);

    k4_q = h * (p_i + k3_p);
    k4_p = h * func(q_i + k3_q);

    q_f = q_i + (k1_q + 2 * k2_q + 2 * k3_q + k4_q) / 6;
    p_f = p_i + (k1_p + 2 * k2_p + 2 * k3_p + k4_p) / 6;
end