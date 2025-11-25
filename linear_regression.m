% Linear Regression Example
% Assuming Grade11_total and Grade12_total are vectors

% Sample data
Grade11_total = [58, 45, 69, 24, 54, 63, 27, 63, 38, 78, 24];
Grade12_total = [80, 52, 81, 44, 106, 97, 46, 74, 42, 62, 18];

p = polyfit(Grade11_total, Grade12_total, 1);
yfit = polyval(p, Grade11_total);
figure;
plot(Grade11_total, Grade12_total, 'o', Grade11_total, yfit, '-');
xlabel('Grade 11 Enrollment');
ylabel('Grade 12 Enrollment');
title('Linear Regression Fit');
legend('Data Points', 'Regression Line');
grid on;

% Correlation coefficient
corr_coeff = corrcoef(Grade11_total, Grade12_total);
fprintf('Correlation Coefficient: %.4f\n', corr_coeff(1,2));
