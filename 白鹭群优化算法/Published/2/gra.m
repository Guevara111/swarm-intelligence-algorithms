function obj = gra(xin)
    global net inputnum hiddennum outputnum input_train output_train outputps
	W1= xin(1:inputnum*hiddennum); %输入层到中间层的权值
	B1 = xin(inputnum*hiddennum+1:inputnum*hiddennum+hiddennum);%中间各层神经元阈值
	W2 =xin(inputnum*hiddennum+hiddennum+1:inputnum*hiddennum+hiddennum+hiddennum*outputnum);%中间层到输出层的权值
	B2 = xin(inputnum*hiddennum+hiddennum+hiddennum*outputnum+1:inputnum*hiddennum+hiddennum+hiddennum*outputnum+outputnum);%输出层各神经元阈值

	net.Iw{1,1}=reshape(W1,hiddennum,inputnum);
	net.Lw{2,1}=reshape(W2,outputnum,hiddennum);
    net.b{1}=reshape(B1,hiddennum,1);                
    net.b{2}=B2';

    an=sim(net,input_train);
    %test_simu=mapminmax('reverse',an,outputps); %把仿真得到的数据还原为原始的数量级
    obj= sum(abs(an-output_train));      %预测值和真实值的误差
	
end