% Question 1 

A = 0.3; 
B = 2.5; 
deltaP = 15; 

G = @(Q) (deltaP ./ Q) - A * log(Q) - B; 
F = @(Q) deltaP ./ (A * log(Q) + B); 

% (a) 

figure; 
Q_range = linspace(0.1, 10, 500); 
plot(Q_range, G(Q_range), 'LineWidth', 1.5); 
hold on; yline(0, 'k--'); 
xlabel('Flow rate Q (mL/s)'); ylabel('G(Q)'); 
title('Plot of G(Q) for Q in (0.1, 10)'); 
grid on; 

% (b) 
Q_star = fzero(G, [0.1, 10]); 
fprintf('Root found: %.6f\n', Q_star); 

% (c) 
n_iter = 6; 
Q_n = zeros(n_iter, 1); 
Q_n(1) = 1; 
for n = 1:n_iter-1 
Q_n(n+1) = F(Q_n(n)); 
end 

% (d) 
errors = abs(Q_n - Q_star); 
figure; 
semilogy(1:n_iter, errors, '-o', 'MarkerFaceColor', 'b'); 
xlabel('Iteration number n'); ylabel('|Q^{(n)} - Q^*|'); 
title('Fixed Point method convergence'); 
grid on;