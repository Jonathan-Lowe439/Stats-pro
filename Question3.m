% Question 3
close all; clear; clc; rng(1,"twister");

theta = 1.5;
c = 1.8;
X0 = 5.0;
T = 200;
dt_vals = linspace(0.8,1.6,81); 
max_abs_X = zeros(size(dt_vals));

for k = 1:length(dt_vals)
    dt = dt_vals(k);
    N = round(T/dt);
    X = X0;
    max_val = abs(X0);

    for n = 1:N
        X = X-theta*X*dt+c*sqrt(dt)*randn();
        if abs(X) > max_val
            max_val = abs(X);
        end
        if max_val > 1e6
            max_val = 1e6;
            break;
        end
    end
    max_abs_X(k) = max_val;
end

figure;

semilogy(dt_vals,max_abs_X,'b.-','LineWidth',1.5,'MarkerSize',10);
hold on;set(gca , "FontSize",18)
xline(2/theta,'r--','LineWidth',1.5);
grid on;
xlabel('Time step $\Delta t$','Interpreter','latex','FontSize',18);
ylabel('$\max|X(t)|$','Interpreter','latex','FontSize',18);
legend('Simulated $\max |X|$','Theoretical $\Delta t_{\max} = \frac{2}{\theta}$', ...
    'Location','northwest','Interpreter','latex','FontSize',15);

figure
dt_test = [1.25,1.32,1.35]; % Below, very close to, and above 1.333
colors = {'b','g','r'};
for i = 1:length(dt_test)
    dt = dt_test(i);
    N = round(T/dt);
    t_vec = (0:N)*dt;
    X_path = zeros(1,N+1);
    X_path(1) = X0;
    for n = 1:N
        X_path(n+1) = X_path(n)-theta*X_path(n)*dt+c*sqrt(dt)*randn();
    end
    semilogy(t_vec,abs(X_path),colors{i},'LineWidth',1.5);
    hold on;
end
grid on;
xlim([0,200]);
set(gca , "FontSize",18)
xlabel('Time $(t)$','Interpreter','latex','FontSize',18);
ylabel('$|X(t)|$','Interpreter','latex','FontSize',18);
legend('$\Delta t = 1.25$ (Stable)','$\Delta t = 1.32$ (Near Boundary)','$\Delta t = 1.35$ (Unstable)', ...
    'Location','northwest','Interpreter','latex','FontSize',14);