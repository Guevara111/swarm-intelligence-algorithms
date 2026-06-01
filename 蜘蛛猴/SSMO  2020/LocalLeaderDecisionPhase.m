function [SM,LL] = LocalLeaderDecisionPhase( SM,GL,LL,confg,NUM,data )
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here

for i=1:confg.nGrp
    
    if LL(i).LimitCount>=confg.LocalLimitCount
        LL(i).LimitCount=0;
        to=min(i*confg.grpSize,confg.nPop);
        from=(i-1)*confg.grpSize+1;
        for k=from:to
            for dim=1:confg.nVar
                if rand >= confg.PR
                    SM(k).Position(dim)=unifrnd(confg.VarMin(dim),confg.VarMax(dim));%x
                else
                    r=notThisInRange(from,to,k);
                    %SM(k).Position(dim)=unifrnd(confg.VarMin(dim),confg.VarMax(dim));%x
                    SM(k).Position(dim) = SM(k).Position(dim) + rand*(GL.Position(dim)-SM(k).Position(dim)) + rand*(SM(r).Position(dim)-LL(i).Position(dim));
                end
            end
            SM(k).Cost=CostFunction(SM(k).Position,NUM,data);
        end
        
        %LOCAL LEADER RESET
        LL(i).Cost=Inf;
        LL(i).Position=zeros(1,confg.nVar);
        for k=from:to
            if Dominates(SM(k).Cost,LL(i).Cost)
                LL(i)=SM(k);
                LL(i).LimitCount=0;
            end
        end
        
    end
end
