% Newton Interpolation Example
% Sample data
x = [1, 2, 4, 5, 6, 7, 9, 10, 11, 13, 15];
y = [10, 12, 20, 30, 40, 50, 70, 80, 90, 110, 130]; % Sample enrollments

x_query = 3; % Example query point
y_est = newton_interp(x, y, x_query);
fprintf('Estimated value at x = %.2f is y = %.4f\n', x_query, y_est);

% Plot
x_plot = linspace(min(x), max(x), 100);
y_plot = arrayfun(@(xq) newton_interp(x, y, xq), x_plot);

figure;
plot(x, y, 'ro', 'MarkerFaceColor', 'r'); hold on;
plot(x_plot, y_plot, 'b-', 'LineWidth', 1.5);
xlabel('x'); ylabel('y');
title('Newton Interpolation');
legend('Data Points', 'Interpolated Curve');
grid on;
