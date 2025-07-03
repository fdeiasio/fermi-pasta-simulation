clc;
close all;

%Parametri della Simulazione
n = 16;
k = 1;
alpha = 0.8;
method = @(q_i, p_i, h, func) runge_kutta(q_i, p_i, h, func);

%Condizioni Iniziali
for i = 1:n
    q(i) = sin(pi * (i - 1) / (n - 1)) + 0.2 * (i - 1) / (n - 1);
    p(i) = 0; 
end

%sim(q, p, 0.5, alpha, k, 10, method);
%phase_sim(q, p, 0.1, alpha, k, method);
energy_sim(q, p, 0.5, alpha, k, method);
