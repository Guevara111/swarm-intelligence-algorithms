clc;clear;close all
disp('UV_three_PerillaSoy_20180601')
load UV_three_PerillaSoy_20180601
names   = ynames;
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
column = 1;
disp(names{column});
X = Spectra(:,150:end);
Y = Target(:,column);
%-----------------KS对数据划分，训练集2/3，预测集1/3-------------------------
%cal                      = Spectra;
%caltar                   = Target(:,column);
[m,n]                    = size(X);
[model,test]             = kenstone(X,floor(2/3*m));
x_train                  = X(model,:);
x_pred                   = X(test,:);
y_train                  = Y(model);
y_pred                   = Y(test);
[m_train,n_train]        = size(x_train);
%---------------------------可调整的参数--------------------------------        
 switch column
   case 1
         maxrank = 12;
         window0 = 17; window1 = 29; window2 = 41;%窗口，取奇数,最小值为3，
         scalen  = 36; waveletfunction = 'sym4';%小波变换的分解尺度及小波函数
         SearchAgents_no = 40;
    case 2
         maxrank = 5;
         window0 = 15; window1 = 5; window2 = 11;%窗口，取奇数,最小值为3，
         scalen  = 6; waveletfunction = 'db11';%小波变换的分解尺度及小波函数
         SearchAgents_no = 10;
    case 3
         maxrank = 9;
         window0 = 51; window1 = 11; window2 = 19;%窗口，取奇数,最小值为3，
         scalen  = 36; waveletfunction = 'sym5';%小波变换的分解尺度及小波函数
         SearchAgents_no = 10;
  end 
%-------------------------------PLS------------------------------------
    disp('偏最小二乘-PLS')
    b                               = simpls(x_train,y_train,maxrank);
    c                               = x_pred*b(:,maxrank);
    [c_train,valpresses]            = loocv(x_train,y_train,maxrank);
    disp('RMSECV,RMSEP,训练集及预测集的R');
    rmsecv_PLS                      = sqrt(valpresses./m_train);
    rmsep_PLS                       = rms(c-y_pred);
    r_train                         = corrcoef(c_train,y_train);
    r_train                         = r_train(1,2);
    r_PLS                           = corrcoef(c,y_pred);
    r_PLS                           = r_PLS(1,2);
    disp([rmsecv_PLS,rmsep_PLS,r_train,r_PLS]);
    clear b c c_train valpresses r_train
    %----------------------------Ensemble-processing-----------------------
    %baseline = [0 1 2 3];scatter = [0 1 2];smoothing = [0 1]; scaling = [0 1 2 3 4];
    t = 1;
    for baseline = 0:3
        switch baseline
            case 0 %无预处理
            x_train          = x_train;
            x_pred           = x_pred;
            case 1 %一阶导数
            x_train          = sgdiff(x_train,2,window1,1);
            x_pred           = sgdiff(x_pred,2,window1,1);
            case 2 %二阶导数
            x_train          = sgdiff(x_train,2,window2,2);
            x_pred           = sgdiff(x_pred,2,window2,2);
            case 3 %CWT
            x_train          = wavderiv(x_train,waveletfunction,scalen);
            x_pred           = wavderiv(x_pred,waveletfunction,scalen);
        end   
        for scatter = 0:2
           switch scatter
                  case 0 %无预处理
                  x_train        = x_train;
                  x_pred         = x_pred;
                  case 1 %SNV
                  x_train        = snv(x_train);
                  x_pred         = snv(x_pred);
                 case 2  %MSC
                 [x_train,Xmean] = ch_mscnc(x_train);
                  x_pred         = ch_mscnv(x_pred,Xmean);
           end
           for smoothing = 0:1
                switch smoothing
                      case 0 %无预处理
                      x_train         = x_train;
                      x_pred          = x_pred;
                      case 1 %SG平滑
                      x_train         = sgdiff(x_train,2,window0,0);
                      x_pred          = sgdiff(x_pred,2,window0,0);
                 end
                for scaling = 0:4
                    switch scaling
                           case 0 %无预处理
                           x_train           = x_train;
                           x_pred            = x_pred;
                           b                 = simpls(x_train,y_train,maxrank);
                           c(:,t)            = x_pred*b(:,maxrank);
                           c_train(:,t)      = loocv(x_train,y_train,maxrank);
                           
                           case 1 % 中心化
                           [xmeancenter,x_train_meancenter,ymean,y_train_meancenter] = meancenterc(x_train,y_train);
                           [x_pred_meancenter] = meancenterv(x_pred,xmeancenter);
                           b                   = simpls(x_train_meancenter,y_train_meancenter,maxrank);
                           c_meancenter        = x_pred_meancenter*b(:,maxrank);
                           c(:,t)              = c_meancenter + repmat(ymean,size(x_pred,1),1);
                           c_train_meancenter  = loocv(x_train_meancenter,y_train_meancenter,maxrank);
                           c_train(:,t)        = c_train_meancenter + repmat(ymean,size(x_train,1),1);
                           case 2  % 标准化,自动归一化,Pearson归一化
                           [xmean,xstd,x_train_normalization,ymean,ystd,y_train_normalization] = normalizationc(x_train,y_train);
                           [x_pred_normalization]  = normalizationv(x_pred,xmean,xstd);
                           b                       = simpls(x_train_normalization,y_train_normalization,maxrank);
                           c_normalization         = x_pred_normalization*b(:,maxrank);
                           c(:,t)                  = c_normalization*ystd + repmat(ymean,size(x_pred,1),1);
                           c_train_normalization   = loocv(x_train_normalization,y_train_normalization,maxrank);  
                           c_train(:,t)            = c_train_normalization*ystd + repmat(ymean,size(x_train,1),1);                        
                           case 3 % Pareto归一化
                           [xmean,xsqrtstd,x_train_Paretoscaling,ymean,ysqrtstd,y_train_Paretoscaling] = Paretoscalingc(x_train,y_train);
                           [x_pred_Paretoscaling]  = Paretoscalingv(x_pred,xmean,xsqrtstd);    
                           b                       = simpls(x_train_Paretoscaling,y_train_Paretoscaling,maxrank);
                           c_Paretoscaling         = x_pred_Paretoscaling*b(:,maxrank);
                           c(:,t)                  = c_Paretoscaling*ysqrtstd  + repmat(ymean,size(x_pred,1),1);
                           c_train_Paretoscaling   = loocv(x_train_Paretoscaling,y_train_Paretoscaling,maxrank);  
                           c_train(:,t)            = c_train_Paretoscaling*ysqrtstd + repmat(ymean,size(x_train,1),1); 
                           case 4 % 最大最小归一化
                           [ps_x,x_train_minmaxscaling,ps_y,y_train_minmaxscaling] = minmaxscalingc(x_train,y_train);
                           [x_pred_minmaxscaling]  = minmaxscalingv(x_pred,ps_x);
                           %加入WOA程序
                           Max_iteration             = 200; % Maximum numbef of iterations
                           dim                       = size(x_train_minmaxscaling,2);
                           Method_Para               = maxrank;
                           Function_name             = 'F_PLS'; % Name of the test function that can be from F_PLS, F_ELM to F_SVR
                           [lb,ub,fobj]              = Get_Functions_details(Function_name,dim,x_train_minmaxscaling,y_train_minmaxscaling,x_pred_minmaxscaling,y_pred,Method_Para);
                           [Best_RMSEP,Best_val,WOA_cg_curve,Fitness]=WOA(SearchAgents_no,Max_iteration,lb,ub,dim,fobj,x_train_minmaxscaling,y_train_minmaxscaling,x_pred_minmaxscaling,y_pred,Method_Para);
                           mean_Fitness              = mean(Fitness,2);
                           Best_sel_index            = find(Best_val==1);
                           %1111111111111111111111%
                           
                           b_WOA                   = simpls(x_train_minmaxscaling(:,Best_sel_index),y_train_minmaxscaling,maxrank);
                           c_WOA                   = x_pred_minmaxscaling(:,Best_sel_index)*b_WOA(:,maxrank);
                           
                           c(:,t)                  = (mapminmax('reverse',c_WOA',ps_y))';    
                           c_train_WOA              = loocv(x_train_minmaxscaling(:,Best_sel_index),y_train_minmaxscaling,maxrank); 
                           c_train(:,t)            = (mapminmax('reverse',c_train_WOA',ps_y))';
                               
                    end
                    select(t,:)     = [baseline scatter smoothing scaling];                    
                    rmsecv_each(t) = rms(c_train(:,t)-y_train);
                    rmsep_each(t)  = rms(c(:,t)-y_pred);
                    %rmsecv_each(t)  = rms(c_train_WOA-y_train);
                    %rmsep_each(t)   = rms(c_WOA-y_pred);
                    R_train_WOA         = corrcoef(c_train(:,t),y_train);
                    r_train_each(t) = R_train_WOA(1,2);
                    R_pred_WOA          = corrcoef(c(:,t),y_pred);
                    r_pred_each(t)  = R_pred_WOA(1,2);
                    t               = t+1;      
                end
            end
        end
    end    
    select_ensemble = 1;
    switch select_ensemble
        case 0
        disp('预处理集成PLS')    
        ensemble_c_train     = mean(c_train,2);
        ensemble_c           = mean(c,2);        
        case 1
        disp('选择性预处理集成PLS')
        index_small          = find(rmsep_each<=rmsep_PLS);
        c_train_select       = c_train(:,index_small);
        c_select             = c(:,index_small);
        ensemble_c_train     = mean(c_train_select,2);
        ensemble_c           = mean(c_select,2);
    end
    rmsecv_ensemble      = rms(ensemble_c_train-y_train);
    rmsep_ensemble       = rms(ensemble_c-y_pred);
    R_train              = corrcoef(ensemble_c_train,y_train);
    r_train_ensemble     = R_train(1,2);
    R_pred               = corrcoef(ensemble_c,y_pred);
    r_pred_ensemble      = R_pred(1,2);
   disp([rmsecv_ensemble,rmsep_ensemble,r_train_ensemble,r_pred_ensemble]);
    figure;plot(rmsep_each,'o');title(names{column});
    hold on;
    line([1 t],[rmsep_ensemble rmsep_ensemble]);text(t*0.99,rmsep_ensemble,'rmsep-ensemble');
    line([1 t],[rmsep_PLS rmsep_PLS]);text(t*0.99,rmsep_PLS,'rmsep-PLS');
    