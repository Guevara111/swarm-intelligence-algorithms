function f = CostFunction( VAL )
%UNTITLED4 Summary of this function goes here
%   Detailed explanation goes here

    x=VAL(1);
    y=VAL(2);
    %f = x^4-4*x^3-2*x^2+5*x+9+y^2-y;
    f=(abs(x)-20)^2+y^2;
end

