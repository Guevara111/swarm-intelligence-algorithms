function SM = GlobalLeaderPhase( SM,GL,confg,NUM,data )
%UNTITLED8 Summary of this function goes here
%   Detailed explanation goes here

    %FITNESS CALCULATION
%     Fitness=calcFitness(SM,confg);
%     prob=(0.9.*Fitness./max(Fitness))+0.1;
    %pr¸Ä½ø
    u=10.^(log(confg.MaxIt)-2);
    alpha=rand;
    runtime=toc;
    xx=(2*u*(runtime-1)/(confg.MaxIt-1)-u);
    prob=1-1/((1+alpha)+exp(xx));
 
    for i=1:confg.nPop
        if rand>=prob
%         if rand>=prob(i)
            continue;
        end
        
        grpNo=1+floor((i-1)/confg.grpSize);
        r=notThisInRange((grpNo-1)*confg.grpSize+1,min(grpNo*confg.grpSize,confg.nPop),i);
        
        randDim=randi([1 confg.nVar]);
        
        newPosition = SM(i).Position;
        newPosition(randDim) = newPosition(randDim) + rand.*(GL.Position(randDim)-newPosition(randDim)) + unifrnd(-1,1,[1,1]).*(SM(r).Position(randDim)-newPosition(randDim));
%         newPosition(randDim) = newPosition(randDim) + rand.*(GL.Position(randDim)-newPosition(randDim)) + unifrnd(-1,1,[1,1]).*(SM(r).Position(randDim)-newPosition(randDim));
        newCost = CostFunction(newPosition,NUM,data);
        
        if Dominates(newCost,SM(i).Cost)
            SM(i).Position = newPosition;
            SM(i).Cost = newCost;
        end
        
    end

end

