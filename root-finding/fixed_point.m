clc;
clear;

g = @(x) sqrt(10/(4+x));  
x0 = 1.5;                   
epsilon = 1e-5;   
N = 100;          


i = 1;                    

while i <= N              
    x1 = g(x0);           

    if abs(x1 - x0) <= epsilon || (abs(x1 - x0) / abs(x1)) < epsilon
        disp('answer to the problem:');
        disp(x1);
        return;           
    end

    i = i + 1;            
    x0 = x1;              
end

disp('Message of failure: Maximum iterations reached.');