% 定义场景大小
x = 100;
y = 50;
z = 20;

% 创建场景
scene = zeros(x, y, z);

% 定义方块大小和间隙大小
block_x = 20;
block_y = 50;
block_z = 3;
gap = 5;

% 在场景中添加方块
for i = 1:4
    % 确定方块的位置
    pos_x = 10 + (i-1) * (block_x + gap);
    pos_y = 1;
    pos_z = 9;

    % 在场景中添加方块
    scene(pos_x:pos_x+block_x-1, pos_y:pos_y+block_y-1, pos_z:pos_z+block_z-1) = 1;
end

% 可视化场景
sliceomatic(scene);
