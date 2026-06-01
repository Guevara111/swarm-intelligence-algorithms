%% get p I
function [p,I] = getpI(graph)

p = zeros(size(graph));
I = zeros(size(graph));

du = sum(graph,2);
du

pi = 0.1 * ones(size(du));
for i=1:length(du)
    for j=1:length(du)
        if graph(i,j) == 1
           p(i,j) = pi(i) * (1/du(i)*(1/du(j)));
           p(j,i) = pi(j) * (1/du(i)*(1/du(j)));
        end
    end
end


ll = zeros(size(graph));

G = graph;
G(G==0)=inf;
for i=1:length(du)
    G(i,i)=0;
end

% floyd
Tpath = floyed(G);

for i=1:length(du)
    for j=i+1:length(du)
        minpath = getPath(Tpath,i,j);
        for k=1:length(minpath)-1
            if minpath(k+1) ~= 0 
                ll(minpath(k),minpath(k+1)) = ll(minpath(k),minpath(k+1)) +1;
                ll(minpath(k+1),minpath(k)) = ll(minpath(k+1),minpath(k)) +1;
            end
        end
    end
end

for i=1:length(du)
    for j=1:length(du)
        I(i,j) = p(i,j) / max(max(p)) + ll(i,j) / max(max(ll));
    end
end



