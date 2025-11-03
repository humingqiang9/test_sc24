% MATLAB script to calculate the sum of a series
% The series used here is the sum of squares from 1 to n

n = 10;  % Define the number of terms
sumatoria = 0;  % Initialize the sum

% Loop to calculate the sum of squares
for i = 1:n
    sumatoria = sumatoria + i^2;
end

fprintf('La suma de la serie es: %d\n', sumatoria);