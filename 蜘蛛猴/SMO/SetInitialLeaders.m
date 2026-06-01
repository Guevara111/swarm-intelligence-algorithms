function [LL,GL] = SetInitialLeaders(SM,GL,LL,confg)
%UNTITLED4 Summary of this function goes here
%   Detailed explanation goes here

    for i=1:confg.nPop 
        grpNo=1+floor((i-1)/confg.grpSize);
        if mod(i,confg.grpSize)==1
            LL(grpNo)=SM(i);
        end
        
        if Dominates(SM(i).Cost,LL(grpNo).Cost)
            LL(grpNo)=SM(i);
        end
    end
    
    for i=1:confg.nGrp
        if Dominates(LL(i).Cost,GL.Cost)
            GL=LL(i);
        end
    end
    GL.LimitCount=0;
    
end

