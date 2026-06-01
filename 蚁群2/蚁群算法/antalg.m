%% ant algorithm to get the optimal path
function path = antalg(peij,I)

m=30;    %% m 蚂蚁个数
Alpha=1;  %% Alpha 表征信息素重要程度的参数
Beta=2;  %% Beta 表征启发式因子重要程度的参数
Rho=0.6; %% Rho 信息素蒸发系数
NC_max=50; %%最大迭代次数
Q=0.0001;         %%信息素增加强度系数

n = size(peij,1);

Eta=I;             %Eta为启发因子
Tau=ones(n,n);     %Tau为信息素矩阵
Tabu=zeros(m,n);   %存储并记录路径的生成
NC=1;               %迭代计数器，记录迭代次数
R_best=zeros(NC_max,n);       %各代最佳路线
L_best=zeros(NC_max,1);   %各代最佳路线的故障强度
L_ave=zeros(NC_max,1);        %各代路线的平均故障强度

while NC<=NC_max        %停止条件之一：达到最大迭代次数，停止
    %%第二步：将m只蚂蚁放到n个城市上
    Randpos=[];   %随即存取
    startp=[6,16,9,7,8,15,13]
    for i=1:(ceil(m/7))
        Randpos=[Randpos,startp(randperm(7))];
    end
    Tabu(:,1)=(Randpos(1,1:m))';   
    %%第三步：m只蚂蚁按概率函数选择下一座城市，完成各自的周游
    for j=2:n     %所在城市不计算
        for i=1:m
            visited=Tabu(i,1:(j-1)); %记录已访问的城市，避免重复访问
            J=zeros(1,(n-j+1));       %待访问的城市
            P=J;                      %待访问城市的选择概率分布
            Jc=1;
            for k=1:n
                if length(find(visited==k))==0   %开始时置0
                    J(Jc)=k;
                    Jc=Jc+1;                         %访问的城市个数自加1
                end
            end
            %下面计算待选城市的概率分布
            try
            for k=1:length(J)
                P(k)=(Tau(visited(end),J(k))^Alpha)*(Eta(visited(end),J(k))^Beta);
            end
            catch
                Tabu(i,j)=0;
                continue;
            end
            
            P=P/(sum(P));
            %按概率原则选取下一个城市
            Pcum=cumsum(P);     %cumsum，元素累加即求和
            Select=find(Pcum>=rand); %若计算的概率大于原来的就选择这条路线
            if length(Select) > 0
               to_visit=J(Select(1));
               Tabu(i,j)=to_visit;
            else
               Tabu(i,j)=0;
            end
        end
    end
    %%每一只蚂蚁，只选择其中的满足约束的一段
    for ant=1:m
        temp = Tabu(ant,:);
        pp=1;
        for kt=1:length(temp)-1
            if temp(kt+1) > 0
            pp = pp * peij(temp(kt),temp(kt+1));
            if pp < 10^(-8)
                Tabu(ant,kt+1:end) = 0;
                break;
            end
            end
        end
    end
    
    if NC>=2
        Tabu(1,:)=R_best(NC-1,:);
    end
    %%第四步：记录本次迭代最佳路线
    L=zeros(m,1);     %开始距离为0，m*1的列向量
    for i=1:m
        R=Tabu(i,:);
        for j=1:(n-1)
            if R(j+1) > 0
               L(i)=L(i)+I(R(j),R(j+1));    % 强度
            end
        end
    end
    L_best(NC)=max(L);           %取大为佳
    pos=find(L==L_best(NC));
    R_best(NC,:)=Tabu(pos(1),:); %此轮迭代后的最佳路线
    L_ave(NC)=mean(L);           %此轮迭代后的平均强度
    NC=NC+1                      %迭代继续

    
    %%第五步：更新信息素
    Delta_Tau=zeros(n,n);        %开始时信息素为n*n的0矩阵
    for i=1:m
        for j=1:(n-1)
            if Tabu(i,j+1) > 0
            Delta_Tau(Tabu(i,j),Tabu(i,j+1))=Delta_Tau(Tabu(i,j),Tabu(i,j+1))+Q*L(i);
            %此次循环在路径（i，j）上的信息素增量
            end
        end
    end
    Tau=(1-Rho).*Tau+Delta_Tau; %考虑信息素挥发，更新后的信息素
    %%第六步：禁忌表清零
    Tabu=zeros(m,n);             %%直到最大迭代次数
end
%%第七步：输出结果
Pos=find(L_best==max(L_best)); %找到最佳路径（非0为真）
BestRoute= R_best(Pos(1),:) %最大迭代次数后最佳路径
BestInten = L_best(Pos(1)) %最大迭代次数后大强度

path = BestRoute;

figure(1) 
plot(L_best)
xlabel('迭代次数')
ylabel('目标函数值')
title('适应度进化曲线')

figure(2)
plot(L_best)
hold on                         %保持图形
plot(L_ave,'r')
title('平均强度和最优强度')     %
legend('最优强度','平均强度');
