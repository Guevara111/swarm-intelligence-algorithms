function SM = LocalLeaderPhase( SM,LL,confg,NUM,data )
%UNTITLED7 Summary of this function goes here
%   sm = sm + u(0,1)(ll-sm) + u(-1,1)(sm'-sm)

    for i=1:confg.nPop
        
        prDim=ceil(unifrnd(0,1,[1,confg.nVar])-confg.PR);
        
        grpNo=1+floor((i-1)/confg.grpSize);
        r=notThisInRange((grpNo-1)*confg.grpSize+1,min(grpNo*confg.grpSize,confg.nPop),i);
        
        %for each dimension
        newPosition = SM(i).Position + prDim.*(unifrnd(0,1,[1, confg.nVar]).*(LL(grpNo).Position-SM(i).Position) + unifrnd(-1,1,[1, confg.nVar]).*(SM(r).Position-SM(i).Position));
        newCost = CostFunction(newPosition,NUM,data);
        
        if Dominates(newCost,SM(i).Cost)
            SM(i).Position = newPosition;
            SM(i).Cost = newCost;
        end
        
    end

end

