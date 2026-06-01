function childPop = crossover(parentPop,p_crs,posBound)

% 获取父代种群数、染色体长度
m = size(parentPop,2);
n = length(parentPop(1).pos.x);

% 将parentPop赋值给childPop，以初始化子代种群
childPop = parentPop;

% 交叉操作
for i = 1:2:m-1
    if rand < p_crs
        idx = round(rand*n);
%         while (idx==0)
%             idx = round(rand*n);
%         end
%         if n==1
%             childPop(i).pos.x=parentPop(i+1).pos.x;
%             childPop(i+1).pos.x=parentPop(i).pos.x;
%             childPop(i).pos.y=parentPop(i+1).pos.y;
%             childPop(i+1).pos.y=parentPop(i).pos.y;
%             childPop(i).pos.z=parentPop(i+1).pos.z;
%             childPop(i+1).pos.z=parentPop(i).pos.z;
%         else
            childPop(i).pos.x = [parentPop(i).pos.x(1:idx), parentPop(i+1).pos.x(idx+1:n)];
            childPop(i+1).pos.x = [parentPop(i+1).pos.x(1:idx), parentPop(i).pos.x(idx+1:n)];
            childPop(i).pos.y = [parentPop(i).pos.y(1:idx), parentPop(i+1).pos.y(idx+1:n)];
            childPop(i+1).pos.y = [parentPop(i+1).pos.y(1:idx), parentPop(i).pos.y(idx+1:n)];
            childPop(i).pos.z = [parentPop(i).pos.z(1:idx), parentPop(i+1).pos.z(idx+1:n)];
            childPop(i+1).pos.z = [parentPop(i+1).pos.z(1:idx), parentPop(i).pos.z(idx+1:n)];
%         end
    end
end

% 将所有控制点按照x/y/z三个方向进行排序
for i = 1:m
    direct=sign([posBound(1,2)-posBound(1,1),posBound(2,2)-posBound(2,1),posBound(3,2)-posBound(3,1)]);
    if direct(1)>=0
        childPop(i).pos.x = sort(childPop(i).pos.x);
    else
        childPop(i).pos.x = sort(childPop(i).pos.x,'descend');
    end
    if direct(2)>=0
        childPop(i).pos.y = sort(childPop(i).pos.y);
    else
        childPop(i).pos.y = sort(childPop(i).pos.y,'descend');
    end
    if direct(3)>=0
        childPop(i).pos.z = sort(childPop(i).pos.z);
    else
        childPop(i).pos.z = sort(childPop(i).pos.z,'descend');
    end
end
