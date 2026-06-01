clc
clear

num_runs=3;
pathLengths = zeros(num_runs, 300);

tuli=[];

for i=1:num_runs
    
    [L_best]=huitul();
    pathLengths(i, :) = L_best;
    xxx=['第',num2str(i),'次'];
    tuli{i}=xxx;
end


%     plot(pathLengths,'LineWidth',1.5);
%    legend(tuli) 

    
 meanPathLengths = mean(pathLengths);
stdPathLengths = std(pathLengths);
%%


figure
 hold on
% plot(pathLengths)
 plot(meanPathLengths)
 plot(meanPathLengths - stdPathLengths)
 plot(meanPathLengths + stdPathLengths)
 legend('平均值', '平均值 - 标准差', '平均值 + 标准差')
 xlabel('迭代次数')
 ylabel('路径长度')


   
