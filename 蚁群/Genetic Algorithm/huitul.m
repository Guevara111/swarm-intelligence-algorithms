% clear all;
% close all;
function [L_best]=huitul()
clc;
tic

%添加子文件夹路径
addpath('dataset');
addpath('GA_ObstacleAvoidance');
addpath('GA_Planning');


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
% figure(1);
% surf(X,Y,dem1);
% zlabel('高程/m')
% shading interp;
% title('三维地形图');
% 
% hold on
size(dem1)

F = griddedInterpolant(X,Y,dem1);
rng(7);
x = rand(10,1)*a;  % 生成 100 个 x 坐标，范围在 0 到 100 之间
y = rand(10,1)*b;  % 生成 100 个 y 坐标，范围在 0 到 100 之间
z = F(x, y);  % 计算每个点的高度
% scatter3(x,y,z,20,'r','filled');
C=[x y z];

rng('shuffle');
%绘制伪彩色图
% figure(2);
% A=pcolor(X,Y,dem1);
% shading interp;
% view(90,90);
% axis off;
% colormap hot;
% title('伪彩色图');

%绘制等高线图
% figure(3);
% B=contour(X,Y,dem1);
% view(90,90);
% axis off;
% title('等高线图');

[M,N] = size(C);
% M为问题的规模  M个城市
distance = zeros(M,M);     % 用来记录任意两个城市之间的距离
GlobalBest = cell(M,M);    % 用来记录任意两个城市之间的路径规划



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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

%% 采用GA求解TSP避障问题

m=50; %初始种群大小
G=300;  %最大迭代次数
pc=0.8; %交叉概率
pm=0.8; %变异概率

%产生初始种群
for i=1:m
    s(i,:)=randperm(M);  %随机打乱城市序列，形成个体
end
[f,p]=objf(s,distance);

gn=1; %迭代次数
while gn<G+1
   for j=1:2:m
      seln=sel(s,p);  %选择操作
      scro=cro(s,seln,pc);  %交叉操作
      scnew(j,:)=scro(1,:);
      scnew(j+1,:)=scro(2,:);
      smnew(j,:)=mut(scnew(j,:),pm);  %变异操作
      smnew(j+1,:)=mut(scnew(j+1,:),pm);
   end
   s=smnew;  %产生了新的种群
   [f,p]=objf(s,distance);  %计算新种群的适应度
   %记录当前代最好和平均的适应度
   [fmax,nmax]=max(f);
   ymean(gn)=1000/mean(f);
   L_best(gn)=1000/fmax;
   %记录当前代的最佳个体
   R_best(gn,:)=s(nmax,:);
%    drawTSP(Clist,x,ymax(gn),gn,0);
   gn=gn+1;
   %pause;
end
gn=gn-1;



% plotFigure(X,Y,dem1,GlobalBest,R_best(G,:),C,L_best(G));


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


toc
% save('L_best.mat', 'L_best');
% figure(5);
% plot(L_best,'LineWidth',1.5);
% title('路径长度变化曲线');
% xlabel('迭代次数');
% ylabel('路径长度数值');
% hold off
% disp(['运行时间: ',num2str(toc)])

end




