clc;clear;

%% 问题的定义
CostFunction = @(x) Sphere(x);%这里改一下

nVar = 5;  % 变量的个数
varSize = [1 nVar]; % 定义变量矩阵

VarMin = -10;  %  自变量的范围
VarMax = 10;


%% ABC参数设置

nPop = 100;   % 定义蜜源的个数
nOnlooker = nPop;  % 引领蜂的个数
MaxIt = 200;   % 最大的迭代次数

a = 1;    % 加速度系数

L = round(0.6*nVar*nPop);  % 定义侦察蜂阈值


%% 初始化操作
% 定义单个蜜源
empty_bee.Position = [];
empty_bee.Cost = [];

% 初始化蜜源数组
pop = repmat(empty_bee,nPop,1);

% 构建全局最优解
BestSol.Cost = inf;

% 创建初始蜜源
for i = 1:nPop
   pop(i).Position = unifrnd(VarMin,VarMax,varSize);   % unifrnd(A,B,[m,n]) 返回m*n的一个矩阵，里面的数[A,B]之间随机数
   pop(i).Cost = CostFunction(pop(i).Position);
   if pop(i).Cost<= BestSol.Cost
       BestSol = pop(i);  
   end  
end

% 放弃的计数器
C = zeros(MaxIt,1);

%% 开始种群迭代

for it = 1:MaxIt
    % 雇佣蜂/引领蜂
    for i = 1:nPop
        % 随机选择一个不等于i的k值
        K = [1:i-1 i+1:nPop];
        k = K(randi([1 size(K,2)]));
        
        % 定义加速度系数
        phi = a * unifrnd(-1,1,varSize);
        
        % 搜索到的新的蜜源位置
        newbee.Position = pop(i).Position + phi.*(pop(i).Position-pop(k).Position);
        
        % 边界处理
        newbee.Position = max(newbee.Position,VarMin);
        newbee.Position = min(newbee.Position,VarMax);
        
        % 计算适应度
        newbee.Cost = CostFunction(newbee.Position);
        
        % 贪婪比较
        if newbee.Cost <= pop(i).Cost
           pop(i) = newbee;
        else
            C(i) = C(i)+1;
        end       
    end
    
    % 计算适应度概率（固定公式）
    F = zeros(nPop,1);
    MeadCost = mean([pop.Cost]);
    for i =1:nPop
       F(i) = exp(-pop(i).Cost/MeadCost);
    end
    
    P = F/sum(F);
    
    % 轮盘赌产生跟随蜂（这里是固定流程轮盘赌）
    
    for m=1:nOnlooker
       i = lunpandu(P);
       
        % 随机选择一个不等于i的k值
        K = [1:i-1 i+1:nPop];
        k = K(randi([1 size(K,2)]));
        
        % 定义加速度系数
        phi = a * unifrnd(-1,1,varSize);
        
        % 搜索到的新的蜜源位置
        newbee.Position = pop(i).Position + phi.*(pop(i).Position-pop(k).Position);
        
        % 边界处理
        newbee.Position = max(newbee.Position,VarMin);
        newbee.Position = min(newbee.Position,VarMax);
        
        % 计算适应度
        newbee.Cost = CostFunction(newbee.Position);
        
        % 贪婪比较
        if newbee.Cost <= pop(i).Cost
           pop(i) = newbee;
        else
            C(i) = C(i)+1;
        end             
        
    end
    
    % 侦察蜂
    for i=1:nPop
       if C(i)>=L
           pop(i).Position = unifrnd(VarMin,VarMax,varSize);
           pop(i).Cost = CostFunction(pop(i).Position);
           C(i) = 0;
           
       end 
    end
    
    % 更新全局最优解
    for i=1:nPop
       if pop(i).Cost <= BestSol.Cost
          BestSol = pop(i); 
       end
    end
    
    
    % 更新当前代的最优解
    BestCost(it) = BestSol.Cost;
    
end

disp(strcat('最优解为',num2str(BestSol.Cost)));
disp(strcat('对应的x为',num2str(BestSol.Position)));

