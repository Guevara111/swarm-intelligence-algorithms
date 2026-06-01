function [pop_new] = Newpop(pop,inds)
%UNTITLED 此处提供此函数的摘要
%   此处提供详细说明

pop1=pop(inds(1));
pop2=pop(inds(2));
bn=size(pop1.Position,2);
pop_new=pop1;
c1=round(rand*(bn-2))+1; %在[1,bn-1]范围内随机产生一个变换位
c2=round(rand*(bn-2))+1;
chb1=min(c1,c2);
chb2=max(c1,c2);
middle=pop_new.Position(chb1+1:chb2);
pop_new.Position(chb1+1:chb2)=pop2.Position(chb1+1:chb2);
pop2.Position(chb1+1:chb2)=middle;

for i=1:chb1
    while find(pop_new.Position(chb1+1:chb2)==pop_new.Position(i))
        zhi=find(pop_new.Position(chb1+1:chb2)==pop_new.Position(i));
        y=pop2.Position(chb1+zhi);
        pop_new.Position(i)=y;
    end
%     while find(pop2.Position(chb1+1:chb2)==pop2.Position(i))
%         zhi=find(pop2.Position(chb1+1:chb2)==pop2.Position(i));
%         y=pop_new.Position(chb1+zhi);
%         pop2.Position(i)=y;
%     end
end

for i=chb2+1:bn
    while find(pop_new.Position(1:chb2)==pop_new.Position(i))
        zhi=find(pop_new.Position(1:chb2)==pop_new.Position(i));
        y=pop2.Position(zhi);
        pop_new.Position(i)=y;
    end
end

% if bn-length(unique(pop_new.Position))==0
%     disp('设计无误！');
% end



end