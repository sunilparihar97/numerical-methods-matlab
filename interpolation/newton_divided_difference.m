clc;
clear all;

x = [1;2;3;5];
f = [1;4;9;25];

n = size(x,1);

b = input('Enter the interpolating pt: ');

for i = 1:n
    d(1,i) = f(i);
end

for i = 1:n-1
    for j = 1:n-i
        d(i+1,j) = (d(i,j+1)-d(i,j))/(x(i+j)-x(j));
    end
end

sm = d(1,1);
p = 1;

for i = 1:n-1
    p = p * (b-x(i));
    sm = sm + d(i+1,1)*p;
end

sm