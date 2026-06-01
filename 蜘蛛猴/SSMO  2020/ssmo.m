clc;
clear;
global NUM
for NUM=1:28
    format long
    load data
    %% MONKEY DEFINITION
    empty_particle.Position=[];
    empty_particle.Cost=[];
    empty_particle.LimitCount=[];
    Gap=0.1;
    Iter=20;   %统计次数
    %% GENERAL CONFIGURATION
    config;
    confg = repmat(empty_config,1,1);
    if NUM==7 && NUM==19 && NUM==28
            confg.VarMin=-50*ones(1,100);confg.VarMax=50*ones(1,100);
        elseif NUM==6
            confg.VarMin=-20*ones(1,100);confg.VarMax=20*ones(1,100);
        elseif NUM==4 && NUM==5 && NUM==9
            confg.VarMin=-10*ones(1,100);confg.VarMax=10*ones(1,100);
        else
            confg.VarMin=-100*ones(1,100);confg.VarMax=100*ones(1,100);
    end
    confg.nVar=100;
    confg.nPop = 50;
    confg.nGrp = 1;
    confg.MaxGrps = 5;
    confg.MaxIt=30;             %最大运行时间
    confg.LocalLimitCount = 50;
    confg.GlobalLimitCount = 1500;
    %confg.LocalLimitCount = 30;
    %confg.GlobalLimitCount = 50;
    confg.PR = 0.1;
    confg.grpSize=ceil(confg.nPop/confg.nGrp);    %每一组的规模
    iter=0;
    Record=[];
    f_bests=[];
   while iter<Iter
    iter=iter+1;
%     fprintf('统计次数=%d\n',iter);
    tt=[];pp=0;
    ttt=timer('TimerFcn','[tt,pp]=test(tt,pp,GL.Cost);','Period',Gap,'ExecutionMode', 'fixedRate','TasksToExecute',confg.MaxIt/Gap+1);
    %% SMO
    SM = repmat(empty_particle,confg.nPop,1);
    LL = repmat(empty_particle,confg.nPop,1);
    GL = repmat(empty_particle,1,1);
    SM = Initialize(SM,confg,NUM,data);
    GL.Cost=Inf;
    [LL,GL] = SetInitialLeaders(SM,GL,LL,confg);
    start(ttt)
    runtime=0;
    it=0;
    tic
    while runtime<=confg.MaxIt
        it=it+1;
        SM = LocalLeaderPhase(SM,LL,confg,NUM,data);
        SM = GlobalLeaderPhase(SM,GL,confg,NUM,data);
        LL = LocalLeaderLearningPhase(SM,LL,confg);
        GL = GlobalLeaderLearningPhase(GL,LL,confg);
        [SM,LL] = LocalLeaderDecisionPhase(SM,GL,LL,confg,NUM,data);
        [GL,LL,confg] = GlobalLeaderDecisionPhase(SM,GL,LL,confg);
        fprintf('统计次数=%d NUM=%d Iteration=%d Cost=%6.30f\n',iter,NUM,it,GL.Cost);
        runtime=toc;
    end
    f_bests(iter,1)=GL.Cost;
    if size(tt,2)==confg.MaxIt/Gap+1
        tt(end)=GL.Cost;
    elseif size(tt,2)<confg.MaxIt/Gap+1
        tt(size(tt,2)+1:confg.MaxIt/Gap+1)=GL.Cost;
    end
    Record{iter}=tt;
    if iter==Iter
        switch NUM
            case 1
                xlswrite('MD2.xlsx',f_bests,'sheet1','A2');
            case 2
                xlswrite('MD2.xlsx',f_bests,'sheet1','B2');
            case 3
                xlswrite('MD2.xlsx',f_bests,'sheet1','C2');
            case 4
                xlswrite('MD2.xlsx',f_bests,'sheet1','D2');
            case 5
                xlswrite('MD2.xlsx',f_bests,'sheet1','E2');
            case 6
                xlswrite('MD2.xlsx',f_bests,'sheet1','F2');
            case 7
                xlswrite('MD2.xlsx',f_bests,'sheet1','G2');
            case 8
                xlswrite('MD2.xlsx',f_bests,'sheet1','H2');
            case 9
                xlswrite('MD2.xlsx',f_bests,'sheet1','I2');
            case 10
                xlswrite('MD2.xlsx',f_bests,'sheet1','J2');
            case 11
                xlswrite('MD2.xlsx',f_bests,'sheet1','K2');
            case 12
                xlswrite('MD2.xlsx',f_bests,'sheet1','L2');
            case 13
                xlswrite('MD2.xlsx',f_bests,'sheet1','M2');
            case 14
                xlswrite('MD2.xlsx',f_bests,'sheet1','N2');
            case 15
                xlswrite('MD2.xlsx',f_bests,'sheet1','O2');
            case 16
                xlswrite('MD2.xlsx',f_bests,'sheet1','P2');
            case 17
                xlswrite('MD2.xlsx',f_bests,'sheet1','Q2');
            case 18
                xlswrite('MD2.xlsx',f_bests,'sheet1','R2');
            case 19
                xlswrite('MD2.xlsx',f_bests,'sheet1','S2');
            case 20
                xlswrite('MD2.xlsx',f_bests,'sheet1','T2');
            case 21
                xlswrite('MD2.xlsx',f_bests,'sheet1','U2');
            case 22
                xlswrite('MD2.xlsx',f_bests,'sheet1','V2');
            case 23
                xlswrite('MD2.xlsx',f_bests,'sheet1','W2');
            case 24
                xlswrite('MD2.xlsx',f_bests,'sheet1','X2');
            case 25
                xlswrite('MD2.xlsx',f_bests,'sheet1','Y2');
            case 26
                xlswrite('MD2.xlsx',f_bests,'sheet1','Z2');
            case 27
                xlswrite('MD2.xlsx',f_bests,'sheet1','AA2');
            case 28
                xlswrite('MD2.xlsx',f_bests,'sheet1','AB2');
            case 29
                xlswrite('MD2.xlsx',f_bests,'sheet1','AC2');
            otherwise
                xlswrite('MD2.xlsx',f_bests,'sheet1','AD2');
        end
    end
  end
        Record100{NUM}=Record;
        [Best,h]=min(f_bests);
        Best=f_bests(h,:);
        Worst=max(f_bests);
        Mean=mean(f_bests);
        Std=std(f_bests);
        xlswrite('jg100.xlsx',Best,'sheet1',strcat('A',char(num2str(NUM))));
        xlswrite('jg100.xlsx',Worst,'sheet1',strcat('B',char(num2str(NUM))));
        xlswrite('jg100.xlsx',Mean,'sheet1',strcat('C',char(num2str(NUM))));
        xlswrite('jg100.xlsx',Std,'sheet1',strcat('D',char(num2str(NUM))));      
end  
save Record100 Record100
