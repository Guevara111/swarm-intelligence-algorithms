%% clear
clear
clc

%% data
graph = zeros(33,33);
graph(1,6)=1;graph(6,1)=1;
graph(1,25)=1;graph(25,1)=1;
graph(2,6)=1;graph(6,2)=1;
graph(2,23)=1;graph(23,2)=1;
graph(3,6)=1;graph(6,3)=1;
graph(3,24)=1;graph(24,3)=1;
graph(4,15)=1;graph(15,4)=1;
graph(4,26)=1;graph(26,4)=1;
graph(5,6)=1;graph(6,5)=1;
graph(5,13)=1;graph(13,5)=1;
graph(5,20)=1;graph(20,5)=1;
graph(5,27)=1;graph(27,5)=1;
graph(6,7)=1;graph(7,6)=1;
graph(6,8)=1;graph(8,6)=1;
graph(6,9)=1;graph(9,6)=1;
graph(6,16)=1;graph(16,6)=1;
graph(7,8)=1;graph(8,7)=1;
graph(7,9)=1;graph(9,7)=1;
graph(7,22)=1;graph(22,7)=1;
graph(9,21)=1;graph(21,9)=1;
graph(9,32)=1;graph(32,9)=1;
graph(10,28)=1;graph(28,10)=1;
graph(11,13)=1;graph(13,11)=1;
graph(11,22)=1;graph(22,11)=1;
graph(12,13)=1;graph(13,12)=1;
graph(12,14)=1;graph(14,12)=1;
graph(12,29)=1;graph(29,12)=1;
graph(13,28)=1;graph(28,13)=1;
graph(14,15)=1;graph(15,14)=1;
graph(14,29)=1;graph(29,14)=1;
graph(15,16)=1;graph(16,15)=1;
graph(15,17)=1;graph(17,15)=1;
graph(15,18)=1;graph(18,15)=1;
graph(16,19)=1;graph(19,16)=1;
graph(17,30)=1;graph(30,17)=1;
graph(17,33)=1;graph(33,17)=1;
graph(18,31)=1;graph(31,18)=1;
graph(19,31)=1;graph(31,19)=1;
graph(21,32)=1;graph(32,21)=1;
graph(22,33)=1;graph(33,22)=1;





[p,I] = getpI(graph);

path = antalg(p,I);

du=sum(graph,2);
du







