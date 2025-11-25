function y_interp = newton_interp(x, y, x_query)
 % Ensure x and y are column vectors
 x = x(:);
 y = y(:);
 n = length(x);
 F = zeros(n,n); % Divided difference table
 F(:,1) = y; % First column is y-values
 % Build the divided difference table
 for j = 2:n
 for i = j:n
 F(i,j) = (F(i,j-1) - F(i-1,j-1)) / (x(i) - x(i-j+1));
 end
 end
 coeff = diag(F); % Coefficients of Newton polynomial
 % Evaluate polynomial at x_query
 y_interp = coeff(1);
 prod_term = 1;
 for j = 2:n
 prod_term = prod_term * (x_query - x(j-1));
 y_interp = y_interp + coeff(j) * prod_term;
 end
end
