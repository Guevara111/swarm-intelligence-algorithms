% 生成10个随机点的坐标
num_points = 10;
x = rand(num_points,1);
y = rand(num_points,1);
z = rand(num_points,1);

% 绘制三维散点图
scatter3(x,y,z,'filled');
xlabel('X');
ylabel('Y');
zlabel('Z');
