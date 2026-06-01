function [s1] = NewSolution(s)
%UNTITLED 此处提供此函数的摘要
%   此处提供详细说明

[~,Num]=size(s);
R=round(rand(1,2)*(Num-1)+1);
while R(1)==R(2)
    R=round(rand(1,2)*(Num-1)+1);
end

s1=s;
s1(R(1))=s(R(2));
s1(R(2))=s(R(1));


end