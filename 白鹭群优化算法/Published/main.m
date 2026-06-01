

clear all 
clc

SearchAgents_no=30; % Number of search agents

Function_name='F10'; % Name of the test function that can be from F1 to F23 (Table 1,2,3 in the paper)

Max_iteration=500; % Maximum numbef of iterations

% Load details of the selected benchmark function
[lb,ub,dim,fobj]=Get_Functions_details(Function_name);

lb = ones(SearchAgents_no, dim) .* lb;
ub = ones(SearchAgents_no, dim) .* ub;
[Best_score,Best_pos,ESOA_cg_curve]=ESOA(SearchAgents_no,Max_iteration,lb,ub,dim,fobj);


figure('Position',[500 500 660 290])
%Draw search space
subplot(1,2,1);
func_plot(Function_name);
title('Parameter space')
xlabel('x_1');
ylabel('x_2');
zlabel([Function_name,'( x_1 , x_2 )'])

%Draw objective space
subplot(1,2,2);
semilogy(ESOA_cg_curve,'Color','r')
title('Objective space')
xlabel('Iteration');
ylabel('Best score obtained so far');

axis tight
grid on
box on
legend('GWO')

display(['The best solution obtained by ESOA is : ', num2str(Best_pos)]);
display(['The best optimal value of the objective funciton found by ESOA is : ', num2str(Best_score)]);




