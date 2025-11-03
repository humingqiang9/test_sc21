% MATLAB script to calculate sum of squares series
sum_series = 0;
for i = 1:10
    sum_series = sum_series + i^2;
end
fprintf('Sum of series: %f\n', sum_series);