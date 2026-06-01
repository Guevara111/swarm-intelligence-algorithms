clc;clear;close all
tic
disp('不同波长选择方法进行预测的RMSEP及R')
load UV_three_PerillaSoy_20180601
meanornot = 1;
mean_method = 1;
switch mean_method
    case 1
       for i = 1:63
        Spectra(i,:)= mean(spectra(3*i-2:3*i,:));             
       end
       Target = target;
    case 2
       Spectra = spectra;
       Target((3*i-2):(3*i))  = target(i); 
end
cal          = Spectra;
caltar       = Target;
for column   =2;
    dataname = ynames{column};
    disp(dataname);
end
  %-----------------------------因子数的确定----------------------------------
switch column
    case 1
         maxrank_PLS = 12; 
         SearchAgents_no = 40;       
    case 2
         maxrank_PLS = 5; 
         SearchAgents_no = 10;     
    case 3
         maxrank_PLS = 17; 
         SearchAgents_no = 10;
     
end    
X = Spectra(:,150:end);
Y = Target(:,column);
%-----------------KS对数据划分，训练集2/3，预测集1/3-------------------------
   [m,n]                      = size(X);
   [model,test]               = kenstone(X,floor(2/3*m));
   x_train0                   = X(model,:);
   x_pred0                    = X(test,:);
   y_train                    = Y(model,:);
   y_pred                     = Y(test,:);
   x_train                    = x_train0;
   x_pred                     = x_pred0;
%----------------------------PLS建模--------------------------------------
b                        = simpls(x_train,y_train,maxrank_PLS); 
[c_train,valpresses]     = loocv(x_train,y_train,maxrank_PLS);
rmsecv_PLS               = rms(c_train-y_train);
R_train                  = corrcoef(c_train,y_train);
r_train                  = R_train(1,2);
c_PLS                    = x_pred*b(:,maxrank_PLS);
rmsep_PLS                = rms(c_PLS-y_pred);
R_PLS                    = corrcoef(c_PLS,y_pred);
r_PLS                    = R_PLS(1,2);
disp('PLS的RMSECV,RMSEP,训练集及预测集的相关系数');
disp([rmsecv_PLS,rmsep_PLS,r_train,r_PLS]);
%----------------------------WOA-PLS--------------------------------------
%参数赋值
Max_iteration             =200; % Maximum numbef of iterations
dim                       = size(x_train,2);
Method_Para               = maxrank_PLS;
Function_name             = 'F_PLS'; % Name of the test function that can be from F_PLS, F_ELM to F_SVR
[lb,ub,fobj]              = Get_Functions_details(Function_name,dim,x_train,y_train,x_pred,y_pred,Method_Para);
[Best_RMSEP,Best_val,WOA_cg_curve,Fitness]=WOA(SearchAgents_no,Max_iteration,lb,ub,dim,fobj,x_train,y_train,x_pred,y_pred,Method_Para);
mean_Fitness              = mean(Fitness,2);
Best_sel_index            = find(Best_val==1);
% wavelength                = 833.3:0.05:2500;
% Sel_wavelength            = wavelength(Best_sel_index);
b_WOAPLS                  = simpls(x_train(:,Best_sel_index),y_train,maxrank_PLS); 
[c_trainWOAPLS,valpresses]= loocv(x_train(:,Best_sel_index),y_train,maxrank_PLS);
rmsecv_WOAPLS             = rms(c_trainWOAPLS-y_train);
R_train_WOAPLS            = corrcoef(c_trainWOAPLS,y_train);
r_train_WOAPLS            = R_train_WOAPLS(1,2);
c_WOAPLS                  = x_pred(:,Best_sel_index)*b_WOAPLS(:,maxrank_PLS);
rmsep_WOAPLS              = rms(c_WOAPLS-y_pred);
R_WOAPLS                  = corrcoef(c_WOAPLS,y_pred);
r_WOAPLS                  = R_WOAPLS(1,2);
disp('WOAPLS的RMSECV,RMSEP,训练集及预测集的相关系数');
disp([rmsecv_WOAPLS,rmsep_WOAPLS,r_train_WOAPLS,r_WOAPLS]);
text_size                 = 16;
figure;plot(WOA_cg_curve);
       set(gca,'fontsize',text_size);
       title(dataname,'fontsize',text_size+1);
       xlabel('score in each iterations','fontsize',text_size);
       ylabel('RMSEP','fontsize',text_size);
figure;plot(Fitness); 
       set(gca,'fontsize',text_size);
       title(dataname,'fontsize',text_size+1);
       xlabel('Number of iterations','fontsize',text_size);
       ylabel('Fitness-RMSEP','fontsize',text_size);
       
figure;plot(Fitness'); 
       set(gca,'fontsize',text_size);
       title(dataname,'fontsize',text_size+1);
       xlabel('Number of Whale optimization  number in each iteration','fontsize',text_size);
       ylabel('Fitness-RMSEP','fontsize',text_size); 
figure;plot(mean_Fitness);
       set(gca,'fontsize',text_size);
       title(dataname,'fontsize',text_size+1);
       xlabel('Average Fitness in each iteration','fontsize',text_size);
       ylabel('Fitness-RMSEP','fontsize',text_size);
figure;plot(spectra(1,:));
hold on
spectra_sel  =(spectra(1,Best_sel_index))
plot(Best_sel_index,spectra_sel,'r*')
toc