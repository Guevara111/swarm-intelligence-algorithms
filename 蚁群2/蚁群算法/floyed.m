%% floyed
function path = floyed(graph)

n = size(graph,1);
path=zeros(n);
for i=1:n
    for j=1:n
        path(i,j) = j;
    end
end
for k=1:n
  for i=1:n
    for j=1:n
      if graph(i,j)>graph(i,k)+graph(k,j)
         graph(i,j)=graph(i,k)+graph(k,j);
         path(i,j)=path(i,k);
      end
    end
  end
end