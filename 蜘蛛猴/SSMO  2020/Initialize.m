function pop = Initialize ( pop,confg,NUM,data )
%UNTITLED6 Summary of this function goes here
%   Detailed explanation goes here

    for i=1:confg.nPop
        pop(i).Position=unifrnd(confg.VarMin,confg.VarMax);
        pop(i).Cost=CostFunction(pop(i).Position,NUM,data);
        pop(i).LimitCount=0;
    end

end

