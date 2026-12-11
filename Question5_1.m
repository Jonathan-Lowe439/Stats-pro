
figure
hold on;
c = 0.4;
T = 100; N = 2^12; dt = T/N;
dW = sqrt(dt)*randn(1,N);
var = c^2/4;
sd = sqrt(var);
R = 2; Dt = R*dt; L = N/R;

M = 10000;
X0 = 0;
Xend = zeros(M,1);

for i = 1:M
    dW = sqrt(dt)*randn(1,N);
    Xtemp = X0;
    for j = 1:L
        Winc = sum(dW(R*(j-1)+1:R*j));
        Xtemp = Xtemp + Dt*(Xtemp-Xtemp.^3) + c*Winc;
    end
    Xend(i) = Xtemp;
end

histogram(Xend(:), 50, 'Normalization','pdf')

x = linspace(-2.5,2.5,100);

p = exp((x.^2-(x.^4)/2)/c^2);
p = p./trapz(x,p);

plot(x,p, 'LineWidth', 2)
xlabel('X(t)')
ylabel('Probability Density')
legend('PDF (c = 0.4)', 'Fokker-Planck', 'Location','north', 'FontSize', 14)
xlim([-3 3])
set(gca, 'FontSize', 18)

figure
hold on;
c = 1.1;
T = 100; N = 2^12; dt = T/N;
dW = sqrt(dt)*randn(1,N);
var = c^2/4;
sd = sqrt(var);
R = 2; Dt = R*dt; L = N/R;

M = 10000;
X0 = 0;
Xend = zeros(M,1);

for i = 1:M
    dW = sqrt(dt)*randn(1,N);
    Xtemp = X0;
    for j = 1:L
        Winc = sum(dW(R*(j-1)+1:R*j));
        Xtemp = Xtemp + Dt*(Xtemp-Xtemp.^3) + c*Winc;
    end
    Xend(i) = Xtemp;
end

histogram(Xend(:), 50, 'Normalization','pdf')

x = linspace(-2.5,2.5,100);

p = exp((x.^2-(x.^4)/2)/c^2);
p = p./trapz(x,p);

plot(x,p, 'LineWidth', 2)
xlabel('X(t)')
ylabel('Probability Density')
legend('PDF (c = 1.1)', 'Fokker-Planck', 'Location','best', 'FontSize', 14)
xlim([-3 3])
set(gca, 'FontSize', 18)

figure
hold on;
c = 1.8;
T = 100; N = 2^12; dt = T/N;
dW = sqrt(dt)*randn(1,N);
var = c^2/4;
sd = sqrt(var);
R = 2; Dt = R*dt; L = N/R;

M = 10000;
X0 = 0;
Xend = zeros(M,1);

for i = 1:M
    dW = sqrt(dt)*randn(1,N);
    Xtemp = X0;
    for j = 1:L
        Winc = sum(dW(R*(j-1)+1:R*j));
        Xtemp = Xtemp + Dt*(Xtemp-Xtemp.^3) + c*Winc;
    end
    Xend(i) = Xtemp;
end

histogram(Xend(:), 50, 'Normalization','pdf')

x = linspace(-2.5,2.5,100);

p = exp((x.^2-(x.^4)/2)/c^2);
p = p./trapz(x,p);

plot(x,p, 'LineWidth', 2)
xlabel('X(t)')
ylabel('Probability Density')
legend('PDF (c = 1.8)', 'Fokker-Planck', 'FontSize', 14)
xlim([-3 3])
set(gca, 'FontSize', 18)