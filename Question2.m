% Question 2
close all;
clear; clc; rng(1);


T = 30.0; 
N = 200; 
dt = T/N;
t = linspace(0,T,N+1);
X0 = 5.0; 
theta = 1.5; 
c = 1.8; 
num_paths = 5; 
X = zeros(num_paths,N+1);
X(:,1) = X0;

for i = 1:num_paths
    for n = 1:N
        xi = randn();
        X(i, n+1) = X(i,n)-theta*X(i,n)*dt+c*sqrt(dt)*xi;
    end
end

X_f0 = zeros(num_paths,N+1);
X_f0(:,1) = X0;

for i = 1:num_paths
    for n = 1:N
        xi = randn();
        X_f0(i,n+1) = X_f0(i,n)+c*sqrt(dt)*xi;
    end
end

figure('Position',[100,100,1100,450]);
subplot(1,2,1);
plot(t,X(1,:),'LineWidth',1.2,'DisplayName','Sample Paths');
hold on;
plot(t,X(2:end,:),'LineWidth',1.2,'HandleVisibility','off');
steady_std = sqrt(c^2/(2*theta));
plot(t,2*steady_std*ones(size(t)),'r--','LineWidth',1.5,'DisplayName','+/- 2 Std Dev (Steady State)');
plot(t,-2*steady_std*ones(size(t)),'r--','LineWidth',1.5,'HandleVisibility','off');
grid on;
xlabel('Time $(t)$','Interpreter','latex','FontSize',18);
ylabel('$X(t)$','Interpreter','latex','FontSize',18);
legend('Location','best','Fontsize',14);

subplot(1,2,2);
plot(t,X_f0,'LineWidth',1.2);
grid on;
xlabel('Time $(t)$','Interpreter','latex','FontSize',18);
ylabel('$X(t)$','Interpreter','latex','FontSize',18);
legend('Sample Paths', 'Location', 'best','Fontsize',14);