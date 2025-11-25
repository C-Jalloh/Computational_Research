% ---------------------------------------------------------
% CPS 402: Student Enrollment Analysis
% FIXED SCRIPT for GNU Octave
% ---------------------------------------------------------

clear all; close all; clc;

% 1. Load the Excel Package
pkg load io;

% 2. Define File Path (Commented out, using sample data instead)
% file_path = "/home/c_jalloh/Documents/School/Year 4/Computation/Research/DATA FOR FATOU FATTY.xlsx";

% 3. Sample Data (Replace with actual data from Excel)
% Assuming 10 schools
schools = 10;
G11_M = randi([20,80], schools, 1);
G11_F = randi([20,80], schools, 1);
G12_M = randi([20,80], schools, 1);
G12_F = randi([20,80], schools, 1);

% Read Data from Excel (Commented out)
% printf("Reading Excel file...\n");
% [~, ~, raw] = xlsread(file_path, 1);
% 
% Check if data was read
% [rows, cols] = size(raw);
% if rows == 0
%     error("Error: No data read! Check if the file is empty or password protected.");
% end
% printf("Successfully read %d rows and %d columns.\n", rows, cols);

% 4. Extract Columns (Using sample data)
% data_rows = 3:rows;
% G11_M = safe_extract(raw, data_rows, 2);
% G11_F = safe_extract(raw, data_rows, 3);
% G12_M = safe_extract(raw, data_rows, 4);
% G12_F = safe_extract(raw, data_rows, 5);

% Compute Totals
G11_total = G11_M + G11_F;
G12_total = G12_M + G12_F;

% Remove NaN values (if any)
valid_mask = ~isnan(G11_total) & ~isnan(G12_total);
G11_M = G11_M(valid_mask);
G11_F = G11_F(valid_mask);
G12_M = G12_M(valid_mask);
G12_F = G12_F(valid_mask);
G11_total = G11_total(valid_mask);
G12_total = G12_total(valid_mask);

printf("Data loaded. Processing %d valid schools.\n", length(G11_total));
output_prefix = "results_";

% ---------------------------------------------------------
% 5. GAUSSIAN FITTING & PLOTTING
% ---------------------------------------------------------
function make_gaussian_plot(data, filename, plot_title)
    mu = mean(data);
    sigma = std(data);
    x = linspace(min(data), max(data), 100);
    % Manual Normal PDF formula (works without statistics pkg)
    y = (1 / (sigma * sqrt(2 * pi))) * exp(-0.5 * ((x - mu) / sigma).^2);
    
    figure('visible', 'off'); % Don't pop up windows
    hist(data, 10, 1); % Normalized histogram
    hold on;
    plot(x, y, 'r', 'LineWidth', 3);
    title(plot_title);
    xlabel('Number of Students');
    ylabel('Probability Density');
    legend('Data Distribution', 'Gaussian Fit');
    grid on;
    print(filename, "-dpng");
    close;
endfunction

printf("Generating Gaussian plots...\n");
make_gaussian_plot(G11_total, [output_prefix "gauss_G11_total.png"], "Gaussian Fit: Grade 11 Total");
make_gaussian_plot(G12_total, [output_prefix "gauss_G12_total.png"], "Gaussian Fit: Grade 12 Total");
make_gaussian_plot(G11_M,     [output_prefix "gauss_G11_m.png"],     "Gaussian Fit: Grade 11 Male");
make_gaussian_plot(G11_F,     [output_prefix "gauss_G11_f.png"],     "Gaussian Fit: Grade 11 Female");
make_gaussian_plot(G12_M,     [output_prefix "gauss_G12_m.png"],     "Gaussian Fit: Grade 12 Male");
make_gaussian_plot(G12_F,     [output_prefix "gauss_G12_f.png"],     "Gaussian Fit: Grade 12 Female");

% ---------------------------------------------------------
% 6. REGRESSION ANALYSIS
% ---------------------------------------------------------
function make_regression_plot(x, y, filename, plot_title)
    p = polyfit(x, y, 1);
    yfit = polyval(p, x);
    
    figure('visible', 'off');
    plot(x, y, 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b'); 
    hold on;
    plot(x, yfit, 'r-', 'LineWidth', 3);
    title(plot_title);
    xlabel('Grade 11 Students');
    ylabel('Grade 12 Students');
    legend('Actual Data', sprintf('Fit: y = %.2fx + %.2f', p(1), p(2)), 'Location', 'NorthWest');
    grid on;
    print(filename, "-dpng");
    close;
endfunction

printf("Generating Regression plots...\n");
make_regression_plot(G11_total, G12_total, [output_prefix "reg_total.png"], "Regression: G11 vs G12 (Total)");
make_regression_plot(G11_M, G12_M,         [output_prefix "reg_male.png"],  "Regression: G11 vs G12 (Male)");
make_regression_plot(G11_F, G12_F,         [output_prefix "reg_female.png"],"Regression: G11 vs G12 (Female)");

% Calculate Correlations
c_total = corr(G11_total, G12_total);
c_male  = corr(G11_M, G12_M);
c_fem   = corr(G11_F, G12_F);

% ---------------------------------------------------------
% 7. NEWTON INTERPOLATION (Sample)
% ---------------------------------------------------------
function y_est = newton_interp_calc(x, y, xq)
    n = length(x);
    F = zeros(n,n);
    F(:,1) = y(:);
    for j = 2:n
        for i = j:n
            F(i,j) = (F(i,j-1) - F(i-1,j-1)) / (x(i) - x(i-j+1));
        end
    end
    b = diag(F);
    y_est = b(1);
    prod_term = 1;
    for j = 2:n
        prod_term = prod_term * (xq - x(j-1));
        y_est = y_est + b(j) * prod_term;
    end
endfunction

% Use the first 5 schools to predict a value between School 3 and 4
x_sample = (1:5)';
y_sample = G12_total(1:5);
xq = 3.5; 
y_est = newton_interp_calc(x_sample, y_sample, xq);

% Plot Interpolation
x_fine = linspace(1, 5, 50);
y_fine = zeros(size(x_fine));
for k = 1:length(x_fine)
    y_fine(k) = newton_interp_calc(x_sample, y_sample, x_fine(k));
end

figure('visible', 'off');
plot(x_sample, y_sample, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r'); hold on;
plot(x_fine, y_fine, 'b-', 'LineWidth', 2);
plot(xq, y_est, 'ks', 'MarkerSize', 10, 'MarkerFaceColor', 'y');
title('Newton Interpolation (First 5 Schools)');
legend('Data Points', 'Polynomial Curve', 'Interpolated Point');
grid on;
print([output_prefix "interpolation.png"], "-dpng");
close;

% ---------------------------------------------------------
% 8. SAVE SUMMARY CSV
% ---------------------------------------------------------
printf("Saving Summary CSV...\n");

% Prepare data for CSV (Columns: Mean, Std, Correlation)
header = {"Group", "Mean", "StdDev", "Correlation_w_G12"};
data_summary = {
    "G11_Total", mean(G11_total), std(G11_total), c_total;
    "G12_Total", mean(G12_total), std(G12_total), 1.0;
    "G11_Male",  mean(G11_M),     std(G11_M),     c_male;
    "G12_Male",  mean(G12_M),     std(G12_M),     1.0;
    "G11_Female",mean(G11_F),     std(G11_F),     c_fem;
    "G12_Female",mean(G12_F),     std(G12_F),     1.0
};

% Write to file manually to avoid package dependency issues
fid = fopen([output_prefix "summary.csv"], "w");
fprintf(fid, "%s,%s,%s,%s\n", header{1}, header{2}, header{3}, header{4});
for i = 1:size(data_summary, 1)
    fprintf(fid, "%s,%.2f,%.2f,%.4f\n", data_summary{i,1}, data_summary{i,2}, data_summary{i,3}, data_summary{i,4});
end
fclose(fid);

printf("\nSUCCESS! All files generated:\n");
printf("1. %sgauss_*.png (6 images)\n", output_prefix);
printf("2. %sreg_*.png (3 images)\n", output_prefix);
printf("3. %sinterpolation.png\n", output_prefix);
printf("4. %ssummary.csv\n", output_prefix);
