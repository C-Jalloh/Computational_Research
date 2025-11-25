% Main MATLAB Script for Student Enrollment Analysis
% This script imports data, performs analyses, and generates plots

% Step 1: Import the Excel dataset
% Replace 'enrollment_data.xlsx' with your actual file name
% data = readtable('enrollment_data.xlsx');
% For demonstration, using sample data

% Sample data structure (replace with readtable output)
% Columns: School, Grade11_Male, Grade11_Female, Grade12_Male, Grade12_Female

schools = 1:10;
Grade11_Male = randi([20,80], 1,10);
Grade11_Female = randi([20,80], 1,10);
Grade12_Male = randi([20,80], 1,10);
Grade12_Female = randi([20,80], 1,10);

% Total enrollments
Grade11_total = Grade11_Male + Grade11_Female;
Grade12_total = Grade12_Male + Grade12_Female;

% Step 2: Descriptive statistics and visualization
fprintf('Descriptive Statistics:\n');
fprintf('Grade 11 Total Mean: %.2f, Std: %.2f\n', mean(Grade11_total), std(Grade11_total));
fprintf('Grade 12 Total Mean: %.2f, Std: %.2f\n', mean(Grade12_total), std(Grade12_total));

% Histograms
figure;
subplot(2,2,1);
histogram(Grade11_Male);
title('Grade 11 Male Enrollment');

subplot(2,2,2);
histogram(Grade11_Female);
title('Grade 11 Female Enrollment');

subplot(2,2,3);
histogram(Grade12_Male);
title('Grade 12 Male Enrollment');

subplot(2,2,4);
histogram(Grade12_Female);
title('Grade 12 Female Enrollment');

% Step 3: Gaussian Fits
run('gaussian_fit.m'); % For each group, modify data inside

% Step 4: Correlation and Regression
run('linear_regression.m');

% For male and female separately
% Male
p_male = polyfit(Grade11_Male, Grade12_Male, 1);
corr_male = corrcoef(Grade11_Male, Grade12_Male);
fprintf('Male Correlation: %.4f\n', corr_male(1,2));

% Female
p_female = polyfit(Grade11_Female, Grade12_Female, 1);
corr_female = corrcoef(Grade11_Female, Grade12_Female);
fprintf('Female Correlation: %.4f\n', corr_female(1,2));

% Step 5: Interpolation (using Newton method)
run('interpolation_demo.m');

% For missing data, e.g., estimate for a new school
% Assume schools are ordered, estimate for school 11
x_interp = 11;
y_interp_total = newton_interp(schools, Grade12_total, x_interp);
fprintf('Estimated Grade 12 total for school 11: %.2f\n', y_interp_total);

% Step 6: Compare results visually
% Plot actual vs predicted from regression
figure;
plot(Grade11_total, Grade12_total, 'o');
hold on;
plot(Grade11_total, polyval(p, Grade11_total), '-');
xlabel('Grade 11 Total');
ylabel('Grade 12 Total');
title('Regression: Actual vs Predicted');
legend('Actual', 'Predicted');
grid on;
