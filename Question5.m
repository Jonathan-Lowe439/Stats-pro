% SDE of f(X) = X - X^3, g(X) = c, for some constant c


randn('state',100)
X0 = [0.2, 0.5, 0.9, -0.2, -0.5, -0.9, 0, 2, 3, -2, -3];
 
M = length(X0);
c = 1.1;
T = 1000;
N = 2^22; dt = T/N;
dW = sqrt(dt)*randn(1,N);
var = c^2/4;
sd = sqrt(var);

R = 2; Dt = R*dt; L = N/R;
Xem = zeros(M,L);                 
Xtemp = X0;
for j = 1:L
    Winc = sum(dW(R*(j-1)+1:R*j));
    Xtemp = Xtemp + Dt*(Xtemp-Xtemp.^3) + c*Winc;
    Xem(:,j) = Xtemp;
end

figure
hold on;
grid on;
set(gca, 'FontSize', 18)
sampPaths = plot(0:Dt:T,[X0(:),Xem], 'LineWidth', 1); 

sd1 = yline(1+2*sd, '--k','LineWidth', 1, 'DisplayName', '+1\pm2\sigma');
yline(1-2*sd, '--k','LineWidth', 1, 'HandleVisibility', 'off');
sdm1 = yline(-1+2*sd, '--b','LineWidth', 1, 'DisplayName', '-1\pm2\sigma');
yline(-1-2*sd, '--b','LineWidth', 1);
clear ylim
ylim([-4 4])

legend([sampPaths(length(X0)),sd1,sdm1],{'Sample Paths', '+1\pm2\sigma', '-1\pm2\sigma'}, 'Location','best','Fontsize',14);

xlabel('Time $(t)$','Interpreter','latex','FontSize',18)
ylabel('$X(t)$','Interpreter','latex','FontSize',18,'Rotation',0,'HorizontalAlignment','right')



% xticks(floor(min(xlim)):100:ceil(max(xlim)));
yticks(floor(min(ylim)):1:ceil(max(ylim)));







