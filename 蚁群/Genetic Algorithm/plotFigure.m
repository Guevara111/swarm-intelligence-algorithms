function plotFigure(X,Y,Z, GlobalBest,R_best,C,L_best)

figure(4)
% 画山峰曲面
surf(X,Y,Z)      % 画曲面图
zlabel('Height/m')
shading interp;
title('Best Path');
hold on

% 画路径
M=length(R_best);
for i=1:(M-1)
    Path = GlobalBest{R_best(i),R_best(i+1)}.path;
    plot3(Path(:,1), Path(:,2),Path(:,3), 'bo--','LineWidth',1);
%     plot3([C(R_best(G,i),1),C(R_best(G,i+1),1)],[C(R_best(G,i),2),C(R_best(G,i+1),2)],[C(R_best(G,i),3),C(R_best(G,i+1),3)],'ro-','LineWidth',2);
    hold on;
end

Path = GlobalBest{R_best(M),R_best(1)}.path;
plot3(Path(:,1), Path(:,2),Path(:,3), 'bo--','LineWidth',1);
hold on 

% 画节点
scatter3(C(:,1), C(:,2), C(:,3),20,'ro','filled');


% 画起点和终点
% scatter3(startPos(1), startPos(2), startPos(3),100,'bs','MarkerFaceColor','y')
% hold on
% scatter3(goalPos(1), goalPos(2), goalPos(3),100,'kp','MarkerFaceColor','y')



% 画路径
% path = GlobalBest.path;
% pos = GlobalBest.pos;
% scatter3(pos.x, pos.y, pos.z, 'go');
% plot3(path(:,1), path(:,2),path(:,3), 'r','LineWidth',2);

title(['Best Path Planning: Shortest Path Length：',num2str(L_best)]);

hold off
grid on

