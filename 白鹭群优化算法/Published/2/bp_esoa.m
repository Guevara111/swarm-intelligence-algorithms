clear
% clc
%%第一步 读取数据
global net inputnum hiddennum outputnum input_test output_test input_train output_train outputps

filename = 'Boston.txt';
%下载
urlwrite('http://archive.ics.uci.edu/ml/machine-learning-databases/housing/housing.data',filename);
%指定名字
inputNames = {'CRIM','ZN','INDUS','CHAS','NOX','RM','AGE','DIS','RAD','TAX','PTRATIO','B','LSTAT'};
outputNames = {'MEDV'};
housingAttributes = [inputNames,outputNames];

%%Import Data 
%格式规范
formatSpec = '%8f%7f%8f%3f%8f%8f%7f%8f%4f%7f%7f%7f%7f%f%[^\n\r]'; 
fileID = fopen(filename,'r'); 
%读取大文件，比起testread方便
dataArray = textscan(fileID, formatSpec, 'Delimiter', '', 'WhiteSpace', '', 'ReturnOnError', false); 
fclose(fileID); 
%写进表格
housing = table(dataArray{1:end-1}, 'VariableNames', {'VarName1','VarName2','VarName3','VarName4','VarName5','VarName6','VarName7','VarName8','VarName9',... 
'VarName10','VarName11','VarName12','VarName13','VarName14'}); 
%Delete the file and clear temporary variables 
clearvars filename formatSpec fileID dataArray ans; 
%%delete housing.txt  
%%Read into a Table 
%重新定义变量名字
housing.Properties.VariableNames = housingAttributes; 
%X特征向量 Y房价
X = housing{:,inputNames}; 
Y = housing{:,outputNames};
%数据处理好了，开始训练
features=X;prices=Y;len = length(prices);
index = randperm(len);%生成1~len 的随机数

%%产生训练集和数据集
%训练集——前70%
p_train = features(index(1:round(len*0.7)),:);%训练样本输入
t_train = prices(index(1:round(len*0.7)),:);%训练样本输出
%测试集——后30%
p_test = features(index(round(len*0.7)+1:end),:);%测试样本输入
t_test = prices(index(round(len*0.7)+1:end),:);%测试样本输出

%%数据归一化
%输入样本归一化
[pn_train,ps1] = mapminmax(p_train');
pn_test = mapminmax('apply',p_test',ps1);
%输出样本归一化
[tn_train,ps2] = mapminmax(t_train');
tn_test = mapminmax('apply',t_test',ps2);

input_train = pn_train;
output_train = tn_train;
input_test = pn_test;
output_test = tn_test;
outputps = ps1;


%节点个数
inputnum=13; % 输入层节点数量
hiddennum=6;% 隐含层节点数量根据自己要求设置
outputnum=1; % 输出层节点数量
%% 第三本 训练样本数据归一化
%[inputn,inputps]=mapminmax(input_train);%归一化到[-1,1]之间，inputps用来作下一次同样的归一化
%[outputn,outputps]=mapminmax(output_train);
%% 第四步 构建BP神经网络
net=newff(input_train,output_train,hiddennum,{'tansig','purelin'},'trainlm');% 建立模型，传递函数使用purelin，采用梯度下降法训练


%加入白鹭群优化算法
SearchAgents_no=10; % 种群数量（可修改）
%Function_name='F5'; % 标准测试函数编号(F1-F23)
Max_iteration=100; % 最大迭代次数(可修改)
dim = inputnum*hiddennum+hiddennum+hiddennum*outputnum+outputnum;
%[lb,ub,dim,fobj]=Get_Functions_details(Function_name);
lb = ones(SearchAgents_no, dim) .* -1;
ub = ones(SearchAgents_no, dim) .* 1;

[Best_score,Best_pos,ESOA_cg_curve]=ESOA(SearchAgents_no,Max_iteration,lb,ub,dim,@gra);
%赋值

W1= Best_pos(1:inputnum*hiddennum); %输入层到中间层的权值
B1 = Best_pos(inputnum*hiddennum+1:inputnum*hiddennum+hiddennum);%中间各层神经元阈值

W2 =Best_pos(inputnum*hiddennum+hiddennum+1:inputnum*hiddennum+hiddennum+hiddennum*outputnum);%中间层到输出层的权值
B2 = Best_pos(inputnum*hiddennum+hiddennum+hiddennum*outputnum+1:inputnum*hiddennum+hiddennum+hiddennum*outputnum+outputnum);%输出层各神经元阈值

net.Iw{1,1}=reshape(W1,hiddennum,inputnum);
net.Lw{2,1}=reshape(W2,outputnum,hiddennum);
net.b{1}=reshape(B1,hiddennum,1);                
net.b{2}=B2';
an=sim(net,input_test);
test_simu=mapminmax('reverse',an, ps2); %把仿真得到的数据还原为原始的数量级
error=abs(test_simu-t_test'); 


%%第十步 真实值与预测值误差比较
%set(gcf,'Position',[0 0 260 220]);
figure(1)
set(gcf,'Position',[0 0 260 220])
plot(t_test,'b')
hold on
plot(test_simu','r')
hold on
%plot(error,'square','MarkerFaceColor','b')
legend('期望值','预测值')
xlabel('数据组数')
ylabel('样本值')
title('BP神经网络测试集的预测值与实际值对比图')



MAE1=sum(abs(error))/1;
MSE1=error*error'/1;
RMSE1=MSE1^(1/2);
disp(['-----------------------误差计算--------------------------'])
disp(['隐含层节点数为',num2str(hiddennum),'时的误差结果如下：'])
disp(['平均绝对误差MAE为：',num2str(MAE1)])
disp(['均方误差MSE为：       ',num2str(MSE1)])
disp(['均方根误差RMSE为：  ',num2str(RMSE1)])

