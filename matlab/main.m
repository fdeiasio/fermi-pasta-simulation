clc;
close all;

%Parametri della Simulazione
n = 16;
k = 1;
alpha = 1.4;
method = @(q_i, p_i, h, func) stormer_verlet(q_i, p_i, h, func);

%Condizioni Iniziali
for i = 1:n
    q(i) = sin(pi * (i - 1) / (n - 1));
    p(i) = 0;
end

%sim(q, p, 0.008, alpha, k, 10, method);
%phase_sim(q, p, 0.005, alpha, k, method);
energy_sim(q, p, 0.03, alpha, k, method);