function [L] = Metropolis(df,T)
%UNTITLED3 此处提供此函数的摘要
%   此处提供详细说明

if df<0 %新解比当前解小的时候，一定接受新解
    L=1;
else
    r=rand(1);
    if r<exp(-df/T) %新解大于当前解的时候，概率接受新解，接受概率取决于当前温度和新解与旧解之差
        L=1;
    else
        L=0;
    end
end

end