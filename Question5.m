% SDE of f(X) = X - X^3, g(X) = c, for some constant c


randn('state',100)
X0 = [0.2, 0.5, 0.9, -0.2, -0.5, -0.9, 0, 2, 5, -2, -5];
M = length(X0);
c = 0.4;
T = 10; N = 2^22; dt = T/N;
dW = sqrt(dt)*randn(1,N);
W = cumsum(dW);

R = 2; Dt = R*dt; L = N/R;        % L EM steps of size Dt = R*dt
Xem = zeros(M,L);                 
Xtemp = X0;
for j = 1:L
    Winc = sum(dW(R*(j-1)+1:R*j));
    Xtemp = Xtemp + Dt*(Xtemp-Xtemp.^3) + c*Winc;
    Xem(:,j) = Xtemp;
end


close all;
plot(0:Dt:T,[X0(:),Xem], 'LineWidth',1), hold off
xlabel('Time (t)','FontSize',12)
ylabel('X(t)','FontSize',16,'Rotation',0,'HorizontalAlignment','right')
set(gca, 'FontSize', 18)
grid on;