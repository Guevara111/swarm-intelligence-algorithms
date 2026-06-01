function [seln] =sel(s,p)
%UNTITLED3 此处提供此函数的摘要
%   此处提供详细说明


inn=size(p,1);
%从种群中选择两个个体
for i=1:2
   r=rand;  %产生一个随机数
   prand=p-r;
   j=1;
   while prand(j)<0  %适应度高，即出现概率大的个体首先被选择出来
       j=j+1;
   end
   seln(i)=j; %选中个体的序号
end


end