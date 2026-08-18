function doy = dayofyear(year, month, day)
%DAYOFYEAR Compute day of year from date
%   doy = dayofyear(year, month, day) returns the day of year (1-366)

daysInMonth = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];

% Check for leap year
if mod(year, 4) == 0 && (mod(year, 100) ~= 0 || mod(year, 400) == 0)
    daysInMonth(2) = 29;
end

doy = sum(daysInMonth(1:month-1)) + day;
end
