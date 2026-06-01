clear all;
close all;
clc;
% % 初始化迭代次数和结果存储向量
% nIter = 300;
% runtime = 3;
% pathLengths = zeros(runtime, nIter);


% 在plot.m中定义要运行的主程序和运行次数
tsp_script = 'tsp3_main.m';
num_runs = 3;

% 为保存参数a的变量分配空间
pathLengths = zeros(num_runs, 300);

% 使用循环运行tsp.m，并将每次运行的参数a保存到数组中
for v = 1:num_runs
    eval('tsp3_main.m');
    pathLengths(v, :) = L_best; % 假设tsp.m中的参数为a，a为1x300的数组
end

% 保存所有的参数a到MAT文件中
save('pathLengths.mat', 'pathLengths');

% global i
% % % 执行10次程序
% for i = 1:3
%     run('tsp3_main.m');
%     filename=strcat('L_best',num2str(i),'.mat');
%     save(filename, 'L_best');
%     pathLengths(i,:) = L_best;
% end

% for v=1:runtime
%     run('tsp3_main.m');
%     filename=strcat('L_best',num2str(v),'.mat');
%     save(filename, 'L_best');
%     pathLengths(v,:) = L_best;
% end

% for v=1:runtime
%     run('tsp3_main.m');
%     load('L_best.mat');
%     pathLengths(v,:) = L_best;
% end


% run('tsp3_main.m');
% filename=strcat('L_best',num2str(1),'.mat');
% save(filename, 'L_best');
% L_best1=load('L_best1.mat');
% pathLengths(1,:) = L_best1;
% 
% run('tsp3_main.m');
% filename=strcat('L_best',num2str(2),'.mat');
% save(filename, 'L_best');
% L_best2=load('L_best2.mat');
% pathLengths(2,:) = L_best2;
% 
% 
% run('tsp3_main.m');
% filename=strcat('L_best',num2str(3),'.mat');
% save(filename, 'L_best');
% L_best3=load('L_best3.mat');
% pathLengths(3,:) = L_best3;





% delete('L_best.mat');
% run('tsp3_main.m');
% L_best2 = load('L_best.mat');
% 
% delete('L_best.mat');
% run('tsp3_main.m');
% L_best3 = load('L_best.mat');


% delete('L_best.mat');
% run('tsp3_main.m');
% load('L_best.mat', 'L_best1')
% pathLengths(1,:) = L_best1;
% 
% 
% delete('L_best.mat');
% run('tsp3_main.m');
% load('L_best.mat', 'L_best2')
% v=size(L_best2);
% pathLengths(2,:) = L_best2;
% 
% delete('L_best.mat');
% run('tsp3_main.m');
% load('L_best.mat', 'L_best3')
% v=size(L_best3);
% pathLengths(3,:) = L_best3;
% 
% 
% run('tsp3_main.m');
% load('L_best.mat')
% pathLengths(1, :) = L_best;

% 计算平均值和标准差
meanPathLengths = mean(pathLengths);
stdPathLengths = std(pathLengths);

% 绘制三条曲线
figure
% hold on
plot(pathLengths)
% plot(meanPathLengths)
% plot(meanPathLengths - stdPathLengths)
% plot(meanPathLengths + stdPathLengths)
% legend('平均值', '平均值 - 标准差', '平均值 + 标准差')
% xlabel('迭代次数')
% ylabel('路径长度')
