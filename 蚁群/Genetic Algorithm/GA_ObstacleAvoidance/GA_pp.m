function [GlobalBest] = GA_pp(s,g,startPos,goalPos,X,Y,Z)
%UNTITLED 此处提供此函数的摘要
%   功能：实现路径规划

%% 设置超参数
chromLength = 3;    % 染色体长度，代表路线的控制点数，未加首末两点
disp(['从' num2str(s) '到' num2str(g) '划分的栅格数 = ' num2str(chromLength)])
p_select = 0.5;      % 选择概率
p_crs = 0.8;         % 交叉概率
p_mut = 0.2;         % 变异概率
popNum = 50;         % 种群规模
iterMax = 200;       % 最大迭代数

%% 种群初始化
% 产生初始种群
% posBound = [startPos(1,1),goalPos(1,1); startPos(1,2),goalPos(1,2);startPos(1,3),goalPos(1,3)];
posBound = [startPos(1,1),goalPos(1,1); startPos(1,2),goalPos(1,2);min(min(Z)),max(max(Z))];
% posBound = sort(posBound,2);
pop = initPop(popNum,chromLength,posBound);

% 计算种群适应度
pop = calFitness(startPos, goalPos, X,Y,Z,pop);

% 更新种群最优
GlobalBest.fitness = inf; % 初始化每一代的最优粒子
[pop,GlobalBest] = calBest(pop,GlobalBest); 

%% 主程序
for i = 1:iterMax    
    % 选择操作
    parentPop = select(pop, p_select);

    % 交叉操作
    childPop = crossover(parentPop,p_crs,posBound);
    
    % 变异操作
    childPop = mutation(childPop,p_mut,posBound);
    
    % 将父代和子代组合得到新的种群
    pop = [parentPop, childPop];
    
    % 计算种群适应度
    pop = calFitness(startPos, goalPos, X,Y,Z,pop);

    % 更新种群最优
    [pop,GlobalBest] = calBest(pop,GlobalBest);
    
    % 把每一代的最优粒子赋值给fitness_beat_iters
    fitness_beat_iters(i) = GlobalBest.fitness;
    
    % 在命令行窗口显示每一代的信息
    disp(['第' num2str(i) '代:' '最优适应度 = ' num2str(fitness_beat_iters(i))]);
    
    % 画图
%     plotFigure(startPos,goalPos,X,Y,Z,GlobalBest);
%     pause(0.001);
end

% 理论最小适应度：直线距离
fitness_best = norm(startPos - goalPos);
disp([ '从' num2str(s) '到' num2str(g) '理论最优适应度 = ' num2str(fitness_best)]);
pause(0.5);


end