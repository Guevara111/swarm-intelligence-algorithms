function [L] = calDist(dislist,s)
%UNTITLED 此处提供此函数的摘要
%   计算总长度，dislist为距离矩阵，s为城市排序序列，L为距离总长度

DistanV=0;
n=size(s,2);
for i=1:(n-1)
    DistanV=DistanV+dislist(s(i),s(i+1));
end
DistanV=DistanV+dislist(s(n),s(1));
L=DistanV;

end