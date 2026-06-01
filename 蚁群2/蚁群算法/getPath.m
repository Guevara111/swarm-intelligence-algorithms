function thisp = getPath(path,i,j)

n = size(path,1);
thisp=i;
while 1
    temp = path(i,j);
    thisp=[thisp,temp];
    if temp ~= j
        i = temp;
    else
        break;
    end
end
