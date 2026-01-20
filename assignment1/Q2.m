% Here i am trying to create a loop of all time jumps the question has
% asked, the following lpop will run through all the time jumps( 3 different jumps), for all
% the 3 marching techniques thus giving 9 total values.
time = [0.1, 0.05, 0.01];
error_explicit = zeros(length(time),1);
error_implicit = zeros(length(time),1);
error_crank = zeros(length(time),1);

for k = 1:length(time)
    dt = time_list(k);
    N  = round(1/dt);
    t  = (0:N)*dt;
    % Analytical solution is being used to calculate the RMSE errors.
    T_exact = exp(-t);

    %% Explicit Euler
    T_exp = zeros(1,N+1); 
    % creating an array of n+1 to keep track of temperatures at all the
    % at every instance uptill N
    T_exp(1) = 1; % setting the initial conditions given in the question

    for n = 1:N
        T_exp(n+1) = T_exp(n) * (1 - dt); % updating the Temperature
    end

    error_explicit(k) = sqrt(mean((T_exp - T_exact).^2));

    %% Implicit Euler
    T_imp = zeros(1,N+1);
    T_imp(1) = 1;

    for n = 1:N
        T_imp(n+1) = T_imp(n) / (1 + dt);
    end

    error_implicit(k) = sqrt(mean((T_imp - T_exact).^2));

    %% Crank–Nicolson
    T_c = zeros(1,N+1);
    T_c(1) = 1;

    factor = (1 - dt/2) / (1 + dt/2);

    for n = 1:N
        T_c(n+1) = factor * T_c(n);
    end

    error_crank(k) = sqrt(mean((T_c - T_exact).^2));

end

%% Result
disp('    time jumps   error explicit  error implicit  error crank');
disp([time_list'   RMSE_explicit   RMSE_implicit   RMSE_CN]);
