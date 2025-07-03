%sine wave
for i = 1:n
    q(i) = sin(2 * pi * (i - 1) / (n - 1));
    p(i) = 0; 
end

%half sine wave
for i = 1:n
    q(i) = sin(pi * (i - 1) / (n - 1));
    p(i) = 0;
end

%other examples
for i = 1:n
    q(i) = sin(pi * (i - 1) / (n - 1)) * (1 + 0.3 * (i - 1) / (n - 1));
    p(i) = 0; 
end

for i = 1:n
    q(i) = ((i - 1) * (n - i) / (n - 1)^2) * (1 + 0.5 * (i - 1) / (n - 1));
    p(i) = 0;
end

for i = 1:n
    q(i) = sin(pi * (i - 1) / (n - 1)) * exp(-0.5 * (i - 1) / (n - 1));
    p(i) = 0; 
end

for i = 1:n
    q(i) = sin(pi * (i - 1) / (n - 1)) + 0.2 * (i - 1) / (n - 1); 
    p(i) = 0; 
end

for i = 1:n
    q(i) = (i - 1)^2 / (n - 1)^2 * (1 - (i - 1) / (n - 1));
    p(i) = 0;
end


