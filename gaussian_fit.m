% Gaussian Fit Example
% Assuming data is a vector of enrollment numbers

% Sample data for demonstration (replace with actual data)
data = [58, 45, 69, 24, 54, 63, 27, 63, 38, 78, 24]; % Example Grade 11 male or something

mu = mean(data);
sigma = std(data);
x = linspace(min(data), max(data), 100);
y = normpdf(x, mu, sigma);
figure;
plot(x, y);
title('Gaussian Fit');
xlabel('Enrollment');
ylabel('Probability Density');
grid on;
