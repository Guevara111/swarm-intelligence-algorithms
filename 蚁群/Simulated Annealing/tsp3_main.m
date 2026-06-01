clear all;
close all;
clc;
tic

%添加子文件夹路径
addpath('dataset');
addpath('GA_ObstacleAvoidance');
addpath('SA_Planning');


%% 读取DEM数据
clc;clear
path = 'dataset\';
[dem1,R] = geotiffread([path,'DEM2.tif']);%读取dem，R为地理信息

%% 3D 可视化
%------------------------------------------------------------------------
% dem1
[X,Y]=deal(dem1); %赋值
[a,b] = size(dem1);%栅格大小
my=(linspace(1,b,b))';
mx=(linspace(1,a,a))';
for i=1:a
    X(i,:)=mx(i);
end
for j=1:b
    Y(:,j)=my(j);
end
% 绘制三维dem
figure(1);
surf(X,Y,dem1);
zlabel('高程/m')
shading interp;
title('三维地形图');

hold on
size(dem1)

F = griddedInterpolant(X,Y,dem1);
rng(7);
x = rand(20,1)*a;  % 生成 100 个 x 坐标，范围在 0 到 100 之间
y = rand(20,1)*b;  % 生成 100 个 y 坐标，范围在 0 到 100 之间
z = F(x, y);  % 计算每个点的高度
scatter3(x,y,z,20,'r','filled');
C=[x y z];

%绘制伪彩色图
figure(2);
A=pcolor(X,Y,dem1);
shading interp;
view(90,90);
axis off;
colormap hot;
title('伪彩色图');

%绘制等高线图
figure(3);
B=contour(X,Y,dem1);
view(90,90);
axis off;
title('等高线图');

[M,N] = size(C);
% M为问题的规模  M个城市
distance = zeros(M,M);     % 用来记录任意两个城市之间的距离
GlobalBest = cell(M,M);    % 用来记录任意两个城市之间的路径规划



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 计算两点之间最短距离
for m=1:M
    for n=1:M
        if m==n
            distance(m,n)=0;
        elseif m<n
            GlobalBest{m,n}=GA_pp(m,n,C(m,:),C(n,:),X,Y,dem1);
            distance(m,n)=GlobalBest{m,n}.fitness;
        else
            GlobalBest{m,n}.fitness=GlobalBest{n,m}.fitness;
            distance(m,n)=GlobalBest{n,m}.fitness;
            GlobalBest{m,n}.path=GlobalBest{n,m}.path(end:-1:1,:);
            GlobalBest{m,n}.pos.x=GlobalBest{n,m}.pos.x(end:-1:1);
            GlobalBest{m,n}.pos.y=GlobalBest{n,m}.pos.y(end:-1:1);
            GlobalBest{m,n}.pos.z=GlobalBest{n,m}.pos.z(end:-1:1);
        end
    end
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 采用模拟退火求解TSP避障问题

T0=50000;
T_end=1e-10;
L=100;
alpha=0.99;

%%初始化路径
S1=randperm(M);%S1代表目前的解
% disp(['初始路线的长度是：',num2str(CalDist(distance,S1))])

T_now=T0;
Tset=1;
p=1;
Calset=CalDist(distance,S1);
while T_now>T_end
    k=1;
    while k<=L
        S_new=NewSolution(S1);
        df=CalDist(distance,S_new)-CalDist(distance,S1);
        if Metropolis(df,T_now)==1 %接受新解
            S1=S_new;
        end
        k=k+1;
    end
    T_now=T_now*alpha;
    p=p+1;
    Tset=[Tset,p];
    cal=CalDist(distance,S1);
    Calset=[Calset,cal];
end

R_best = S1;
L_best = Calset(end);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 采用GA求解TSP避障问题

% m=50; %初始种群大小
% G=300;  %最大迭代次数
% pc=0.8; %交叉概率
% pm=0.8; %变异概率
% 
% %产生初始种群
% for i=1:m
%     s(i,:)=randperm(M);  %随机打乱城市序列，形成个体
% end
% [f,p]=objf(s,distance);
% 
% gn=1; %迭代次数
% while gn<G+1
%    for j=1:2:m
%       seln=sel(s,p);  %选择操作
%       scro=cro(s,seln,pc);  %交叉操作
%       scnew(j,:)=scro(1,:);
%       scnew(j+1,:)=scro(2,:);
%       smnew(j,:)=mut(scnew(j,:),pm);  %变异操作
%       smnew(j+1,:)=mut(scnew(j+1,:),pm);
%    end
%    s=smnew;  %产生了新的种群
%    [f,p]=objf(s,distance);  %计算新种群的适应度
%    %记录当前代最好和平均的适应度
%    [fmax,nmax]=max(f);
%    ymean(gn)=1000/mean(f);
%    L_best(gn)=1000/fmax;
%    %记录当前代的最佳个体
%    R_best(gn,:)=s(nmax,:);
% %    drawTSP(Clist,x,ymax(gn),gn,0);
%    gn=gn+1;
%    %pause;
% end
% gn=gn-1;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 采用蚁群算法求解TSP避障问题
% m = 50;   % 蚂蚁的个数   一般取10-50    
% alpha =2;   %  信息素的重要程度    一般取【1,4】
% beta =  7;    %  启发式英子的重要程度   一般取【3,5】
% rho = 0.2;    % 信息素蒸发系数
% G = 300;
% Q = 100; % 信息素增加系数
% Eta = 1./distance;  % 启发式因子
% Tau = ones(M,M);  % 信息素矩阵  存储着每两个城市之间的信息素的数值
% 
% Tabu = zeros(m,M);  % 禁忌表，记录每只蚂蚁走过的路程
% gen = 1;  
% R_best = zeros(G,M);  % 各代的最佳路线
% L_best = inf.*ones(G,1);   % 每一代的最佳路径的长度     初始假设为无穷大
% %   开始迭代计算
% while gen<=G
%     %  将m只蚂蚁放到n个城市上
%     random_pos = [];
%     for i=1:(ceil(m/M))  % m只蚂蚁随即放到M座城市 
%         random_pos = [random_pos,randperm(M)];   %  random_pos=[1~31 + 1~31]   将每只蚂蚁放到随机的城市  在random_pos 中随机选择m个数，代表蚂蚁的初始城市
%     end
%     Tabu(:,1) = (random_pos(1,1:m))';   % 第一次迭代每只蚂蚁的禁忌表
%     
%     for i=2:M      %  从第二个城市开始
%         for j=1:m   %  每只蚂蚁
%             visited = Tabu(j,1:(i-1));   %  在访问第i个城市的时候，第j个蚂蚁访问过的城市
%             % visited=visited(1,:);
%             unvisited = zeros(1,(M+1-i));  %  待访问的城市
%             visit_P = unvisited;   %  蚂蚁j访问剩下的城市的概率
%             count = 1;
%             for k=1:M   % 这个循环是找出未访问的城市  
%                 if isempty(find(visited==k))   %还没有访问过的城市  如果成立。则证明第k个城市没有访问过
%                     unvisited(count) = k;
%                     count = count+1;
%                 end
%             end
%             %  计算待选择城市的概率
%             for k=1:length(unvisited)    % Tau(visited(end),unvisited(k))访问过的城市的最后一个与所有未访问的城市之间的信息素
%                 visit_P(k) = ((Tau(visited(end),unvisited(k)))^alpha)*(Eta(visited(end),unvisited(k))^beta);
%             end
%             visit_P = visit_P/sum(visit_P);   %  访问每条路径的概率的大小
%             %   按照概率选择下一个要访问的城市
%             %   这里运用轮盘赌选择方法      这里也可以选择选择概率最大的路径去走， 这里采用轮盘赌选择法。
%             Pcum = cumsum(visit_P);
%             selected = find(Pcum>=rand);
%             to_visited = unvisited(selected(1));
%             Tabu(j,i) = to_visited;  % 添加到禁忌表
%         end
%     end
%     if gen>=2
%         Tabu(1,:) = R_best(gen-1,:);
%     end
%     %  记录m只蚂蚁迭代的最佳路线
%     L = zeros(1,m);
%     for i=1:m
%         R = Tabu(i,:);
%         L(i) = distance(R(M),R(1));   % 因为要走一周回到原来的地点    
%         for j=1:(M-1)
%             L(i) = L(i)+distance(R(j),R(j+1));
%         end
%     end
%     L_best(gen) = min(L);    %  记录每一代中路径的最短值
%     pos = find(L==L_best(gen));
%     R_best(gen,:) = Tabu(pos(1),:);   % 最优的路径 
%     %  更新信息素的值
%     Delta_Tau = zeros(M,M);
%     for i=1:m   %  m只蚂蚁
%         for j=1:(M-1)   %  M座城市
%             Delta_Tau(Tabu(i,j),Tabu(i,j+1)) = Delta_Tau(Tabu(i,j),Tabu(i,j+1)) + Q/L(i);    %  m只蚂蚁的信息素累加 这里采用的是论文中ant-cycle模型
%         end
%        Delta_Tau(Tabu(i,M),Tabu(i,1)) = Delta_Tau(Tabu(i,M),Tabu(i,1)) + Q/L(i); 
%      end
%     Tau = (1-rho).*Tau+Delta_Tau;   % 更新路径上的信息素含量
%     %  禁忌表清零
%     Tabu = zeros(m,M);
%     pause(0.05);
%     gen = gen+1;
% end


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% figure;
% surf(X,Y,dem1);
% zlabel('高程/m')
% shading interp;
% title('最佳路径图');
% hold on
% 
% for i=1:(M-1)
%     plot3([C(R_best(G,i),1),C(R_best(G,i+1),1)],[C(R_best(G,i),2),C(R_best(G,i+1),2)],[C(R_best(G,i),3),C(R_best(G,i+1),3)],'ro-','LineWidth',2);
%     hold on;
% end
% 
% plot3([C(R_best(G,M),1),C(R_best(G,1),1)],[C(R_best(G,M),2),C(R_best(G,1),2)],[C(R_best(G,M),3),C(R_best(G,M),3)],'ro-','LineWidth',2);
% title(['最短路径：',num2str(L_best(G))]);
% grid on
% hold off;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
toc

% plotFigure(X,Y,dem1,GlobalBest,R_best(G,:),C,L_best(G));
%% 绘图
plotFigure(X,Y,dem1,GlobalBest,R_best,C,L_best);

figure(5);
plot(Calset,'LineWidth',1.5);
title('路径长度变化曲线');
xlabel('迭代次数');
ylabel('路径长度数值');
hold off
disp(['运行时间: ',num2str(toc)])





