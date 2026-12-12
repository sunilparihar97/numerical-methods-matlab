clc;
clear all;

x = [-4;-2;2];
f = [33;7;3];

n = size(x,1);

p = input('Enter the point of interpolating factor: ');

sm = 0;

for i = 1:n
    l(i) = 1;
end

for i = 1:n
    for j = 1:n
        if i ~= j
            l(i) = l(i) * (p-x(j))/(x(i)-x(j));
        end
    end
end

for i = 1:n
    sm = sm + l(i)*f(i);
end

fprintf('The sum is %f\n',sm);