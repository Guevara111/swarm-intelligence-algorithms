function f=CostFunction(x,test_C,data)
%%  CEC2017 
[n,D]=size(x);
M=10^8;
ES=10^-4;
if test_C==1
%% C01 
    O=data.O1(1:D);
    f=zeros(1,n); 
    z=x-O;
    for i=1:n
        g=0;
        for j=1:D
            g=g+z(i,j)^2-5000*cos(0.1*pi*z(i,j))-4000;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        f4=0;
        for j=1:D
            f3=f3+z(i,j);
            f4=f4+f3^2;
        end
        f(i)=f4+M*(f1+f2);            
    end
elseif test_C==2
%% C02 
    O=data.O2(1:D);
    if D==2
        M1=data.C02_M_2;
    elseif D==10
        M1=data.C02_M_10;
    elseif D==30
         M1=data.C02_M_30;
    elseif D==50
         M1=data.C02_M_50;
    elseif D==100
         M1=data.C02_M_100;
    elseif D==300
         M1=data.C02_M_300;
    elseif D==500
         M1=data.C02_M_500;
    end
    f=zeros(1,n); 
    z=x-O;
    y=(M1*z')';
    for i=1:n
        g=0;
        for j=1:D
            g=g+y(i,j)^2-5000*cos(0.1*pi*y(i,j))-4000;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        f4=0;
        for j=1:D
            f3=f3+z(i,j);
            f4=f4+f3^2;
        end
        f(i)=f4+M*(f1+f2);            
    end
elseif test_C==3
%% C03  
    O=data.O1(1:D);
%     O=10*ones(1,D);
    f=zeros(1,n); 
    h=zeros(1,2*D);
    z=x-repmat(O,size(x,1),1);
    for i=1:n
        g=0;
        r=0;
        for j=1:D
            g=g+z(i,j)^2-5000*cos(0.1*pi*z(i,j))-4000;
            r=r-z(i,j)*sin(0.1*pi*z(i,j));
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f5=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            else
                r(j)=abs(r(j))+1;
            end
            f5=f5+(r(j))^2;
        end
        f3=0;
        f4=0;
        for j=1:D
            f3=f3+z(i,j);
            f4=f4+f3^2;
        end
        f(i)=f4+M*(f1+f2+f5);            
    end
elseif test_C==4
%% C04 
    O=data.O4(1:D);
    f=zeros(1,n); 
    z=x-O;
    h=zeros(1,2*D);
    for i=1:n
        g=zeros(1,2);
        for j=1:D
            g(1)=g(1)-z(i,j)*sin(2*z(i,j));
            g(2)=g(2)+z(i,j)*sin(z(i,j));
            h(j)=x(i,j)+10;
            h(D+j)=10-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=sum(z(i,:).^2-10*cos(2*pi*z(i,:))+10);
        f(i)=f3+M*(f1+f2);            
    end
elseif test_C==5
%% C05  
    O=data.O5(1:D);
    if D==2
        M1=data.C05_M1_2;
        M2=data.C05_M2_2;
    elseif D==10
        M1=data.C05_M1_10;
        M2=data.C05_M2_10;
    elseif D==30
        M1=data.C05_M1_30;
        M2=data.C05_M2_30;
    elseif D==50
        M1=data.C05_M1_50;
        M2=data.C05_M2_50;
    elseif D==100
        M1=data.C05_M1_100;
        M2=data.C05_M2_100;
    elseif D==300
        M1=data.C05_M1_300;
        M2=data.C05_M2_300;
    elseif D==500
        M1=data.C05_M1_500;
        M2=data.C05_M2_500;
    end
f=zeros(1,n); 
h=zeros(1,2*D);
z=x-O;
y=(M1*z')';
w=(M2*z')';
for i=1:n
    g=zeros(1,2);
    for j=1:D
        g(1)=g(1)+y(i,j)^2-50*cos(2*pi*y(i,j))-40;
        g(2)=g(2)+w(i,j)^2-50*cos(2*pi*w(i,j))-40;
        h(j)=x(i,j)+10;
        h(D+j)=10-x(i,j);    
    end
    k=g-0;
    f1=0;
    for j=1:length(h)
        if h(j)>=0
           h(j)=0;
        end
        f1=f1+h(j)^2;
    end
    f2=0;
    for j=1:length(k)
        if k(j)<=0
            k(j)=0;
        end
        f2=f2+k(j)^2;
    end
    f3=sum(100*(z(i,1:end-1).^2-z(i,2:end)).^2+(z(i,1:end-1)-1).^2);
    f(i)=f3+M*(f1+f2);            
end 
elseif test_C==6
%% C06  
    O=data.O6(1:D);
    f=zeros(1,n); 
    h=zeros(1,2*D);
    z=x-O;
    for i=1:n
        r=zeros(1,6);
        for j=1:D
            r(1)=r(1)-z(i,j)*sin(z(i,j));
            r(2)=r(2)+z(i,j)*sin(pi*z(i,j));
            r(3)=r(3)-z(i,j)*cos(z(i,j));
            r(4)=r(4)+z(i,j)*cos(pi*z(i,j));
            r(5)=r(5)+z(i,j)*sin(2*sqrt(abs(z(i,j))));
            r(6)=r(6)-z(i,j)*sin(2*sqrt(abs(z(i,j))));
            h(j)=x(i,j)+20;
            h(D+j)=20-x(i,j);    
        end
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            else
                r(j)=abs(r(j))+1;
            end
            f2=f2+r(j)^2;
        end
        f3=sum(z(i,:).^2-10*cos(2*pi*z(i,:))+10);
        f(i)=f3+M*(f1+f2);            
    end
elseif test_C==7
%% C07   
    O=data.O7(1:D);
    f=zeros(1,n); 
    h=zeros(1,2*D);
    z=x-O;
    for i=1:n
        r=zeros(1,2);
        for j=1:D
            r(1)=r(1)+z(i,j)-100*cos(0.5*z(i,j))+100;
            r(2)=r(2)-(z(i,j)-100*cos(0.5*z(i,j))+100);
            h(j)=x(i,j)+50;
            h(D+j)=50-x(i,j);    
        end
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f2=f2+r(j)^2;
        end
        f3=sum(z(i,:).*sin(z(i,:)));
        f(i)=f3+M*(f1+f2);            
    end
elseif test_C==8    
%% C08  
    O=data.O1(1:D);
    f=zeros(1,n); 
    h=zeros(1,2*D);
    z=x-O;
    y=z(:,1:2:end);
    w=z(:,2:2:end);
    for i=1:n
        r=zeros(1,2);
        p=zeros(1,2);
        for j=1:D/2
            p(1)=p(1)+y(i,j);
            r(1)=r(1)+p(1)^2;
            p(2)=p(2)+w(i,j);
            r(2)=r(2)+p(2)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f2=f2+r(j)^2;
        end
        f3=max(z(i,:));
        f(i)=f3+M*(f1+f2); 
    end
elseif test_C==9
%% C09  
    O=data.O4(1:D);
    f=zeros(1,n); 
    h=zeros(1,2*D);
    z=x-O;
    y=z(:,1:2:end);
    w=z(:,2:2:end);
    for i=1:n
        r=zeros(1,1);
        g=ones(1,1);
        for j=1:D/2
            g=g*w(i,j);
            h(j)=x(i,j)+10;
            h(D+j)=10-x(i,j); 
            if j<=D/2-1
                r=r+(y(i,j)^2-y(i,j+1))^2;
            end
        end
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f2=f2+r(j)^2;
        end
        f3=0;
        for j=1:length(g)
            if g(j)<=0
               g(j)=0;
            end
            f3=f3+g(j)^2;
        end
        f4=max(z(i,:));
        f(i)=f4+M*(f1+f2+f3); 
    end
elseif test_C==10
%% C10   
    O=data.O1(1:D);
    f=zeros(1,n); 
    h=zeros(1,2*D);
    z=x-O;
    for i=1:n
        r=zeros(1,2);
        p=zeros(1,1);
        for j=1:D
            p=p+z(i,j);
            r(1)=r(1)+p^2;
            if j<=D-1
                r(2)=r(2)+(z(i,j)-z(i,j+1))^2;
            end
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j); 
        end
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f2=f2+r(j)^2;
        end
        f3=max(z(i,:));
        f(i)=f3+M*(f1+f2); 
    end
elseif test_C==11
%% C11   O=(0,0,0,...,0)   
    O=data.O1(1:D);
    f=zeros(1,n);
    h=zeros(1,2*D);
    z=x-O;
    for i=1:n
        r=zeros(1,1);
        g=ones(1,1);
        for j=1:D
            g=g*z(i,j);
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j); 
            if j<=D-1
                r=r+(z(i,j)-z(i,j+1))^2;
            end
        end
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f2=f2+r(j)^2;
        end
        f3=0;
        for j=1:length(g)
            if g(j)<=0
               g(j)=0;
            end
            f3=f3+g(j)^2;
        end
        f4=sum(z(i,:));
        f(i)=f4+M*(f1+f2+f3); 
    end
elseif test_C==12
%% C12       
    O=data.O1(1:D);
    f=zeros(1,n); 
    y=x-O;
    h=zeros(1,2*D);
    for i=1:n
        g=4;
        r=-4;
        for j=1:D
            g=g-abs(y(i,j));
            r=r+y(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f4=sum(y(i,:).^2-10*cos(2*pi*y(i,:))+10);
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==13
%% C13     f*=0 
    O=data.O1(1:D);
    f=zeros(1,n); 
    y=x-O;
    h=zeros(1,2*D);
    for i=1:n
        g=[-100,-2*D,5];
        for j=1:D
            g(1)=g(1)+y(i,j)^2-10*cos(2*pi*y(i,j))+10;
            g(2)=g(2)+y(i,j);
            g(3)=g(3)-y(i,j);
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=sum((y(i,1:end-1).^2-y(i,2:end)).^2+(y(i,1:end-1)-1).^2);
        f(i)=f3+M*(f1+f2);            
    end
elseif test_C==14
%% C14   不同维度的最优函数值也不相同    
    O=data.O1(1:D);
    f=zeros(1,n); 
    y=x-O;
    h=zeros(1,2*D);
    for i=1:n
        g=1;
        r=-4;
        for j=1:D
            if j==1
               g=g-abs(y(i,j));
            else
               g=g+y(i,j)^2;
            end
            r=r+y(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f4=-20*exp(-0.2*sqrt(sum(y(i,:).^2)/D))+20-exp(sum(cos(2*pi*y(i,:)))/D)+exp(1);
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==15
%% C15  
    O=data.O1(1:D);
    f=zeros(1,n); 
    y=x-O;
    h=zeros(1,2*D);
    for i=1:n
        g=-100*D;
        f4=max(abs(y(i,:)));
        r=cos(f4)+sin(f4);
        for j=1:D
            g=g+y(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==16
%% C16      f*=0  
    O=data.O1(1:D);
    f=zeros(1,n); 
    y=x-O;
    h=zeros(1,2*D);
    for i=1:n
        g=-100*D;
        f4=sum(abs(y(i,:)));
        r=(cos(f4)+sin(f4))^2-exp(cos(f4)+sin(f4))-1+exp(1);
        for j=1:D
            g=g+y(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==17
%% C17     
    O=data.O1(1:D);
    f=zeros(1,n); 
    y=x-O;
    h=zeros(1,2*D);
    for i=1:n
        g=1;
        r=-4*D;
        for j=1:D
            s=0;
            for k=1:D
                if j~=k
                    s=s+y(i,j)^2;
                end
            end
            g=g-sign(abs(y(i,j))-s-1);
            r=r+y(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f4=sum(y(i,:).^2)/4000+1-prod(cos(y(i,:)./sqrt(1:D)));
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==18
%% C18    f*=D    
    O=data.O1(1:D);
    f=zeros(1,n); 
    y=x-O;
    h=zeros(1,2*D);
    z=zeros(n,D);
    for i=1:n
        g=[1,-100*D];
        r=0;
        for j=1:D
            if abs(y(i,j))<0.5
                z(i,j)=y(i,j);
            else
                z(i,j)=0.5*round(2*y(i,j));
            end
            g(1)=g(1)-abs(y(i,j));
            g(2)=g(2)+y(i,j)^2;
            if j<=D-1
               r=r+100*(y(i,j)^2-y(i,j+1))^2;
            end
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        r=r+prod(sin(pi*(y(i,:)-1)).^2);
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f4=sum(z(i,:).^2-10*cos(2*pi*z(i,:))+10);
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==19
%% C19
    O=data.O7(1:D);
    y=x-O;
    f=zeros(1,n);
    h=zeros(1,2*D);
    for i=1:n
        g=[(D-1)*10/exp(-5),-0.5*D];
        for j=1:D
            if j<=D-1
               g(1)=g(1)-10*exp(-0.2*sqrt(y(i,j)^2+y(i,j+1)^2));
            end
            g(2)=g(2)+sin(2*y(i,j))^2;
            h(j)=x(i,j)+50;
            h(D+j)=50-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=sum(sqrt(abs(y(i,:)))+2*sin(y(i,:).^3));
        f(i)=f3+M*(f1+f2);            
    end
elseif test_C==20
%%   C20  
    O=data.O1(1:D);
    f=zeros(1,n); 
    y=x-O;
    h=zeros(1,2*D);
    for i=1:n
        g=zeros(1,2);
        g(1)=cos(sum(y(i,:))).^2-0.25*cos(sum(y(i,:)))-0.125;
        g(2)=exp(cos(sum(y(i,:))))-exp(0.25);
        for j=1:D
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:D
            if j<=D-1
               f3=f3+0.5+(sin(sqrt(y(i,j)^2+y(i,j+1)^2))^2-0.5)/(1+0.001*sqrt(y(i,j)^2+y(i,j+1)^2))^2; 
            else
               f3=f3+0.5+(sin(sqrt(y(i,j)^2+y(i,1)^2))^2-0.5)/(1+0.001*sqrt(y(i,j)^2+y(i,1)^2))^2;
            end  
        end
        f(i)=f3+M*(f1+f2);            
    end
elseif test_C==21
%% C21        f*=0   
    O=data.O2(1:D);
    if D==2
        M1=data.C02_M_2;
    elseif D==10
        M1=data.C02_M_10;
    elseif D==30
         M1=data.C02_M_30;
    elseif D==50
         M1=data.C02_M_50;
    elseif D==100
         M1=data.C02_M_100;
    elseif D==300
         M1=data.C02_M_300;
    elseif D==500
         M1=data.C02_M_500;
    end
    f=zeros(1,n); 
    y=(x-O);
    z=(M1*y')';
    h=zeros(1,2*D);
    for i=1:n
        g=4;
        r=-4;
        for j=1:D
            g=g-abs(z(i,j));
            r=r+z(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f4=sum(z(i,:).^2-10*cos(2*pi*z(i,:))+10);
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==22
%% C22 
    O=data.O2(1:D);
    if D==2
         M1=data.C02_M_2;
    elseif D==10
         M1=data.C02_M_10;
    elseif D==30
         M1=data.C02_M_30;
    elseif D==50
         M1=data.C02_M_50;
    elseif D==100
         M1=data.C02_M_100;
     elseif D==300
         M1=data.C02_M_300;
    elseif D==500
         M1=data.C02_M_500;
    end
    f=zeros(1,n); 
    z=(M1*(x-O)')';
    h=zeros(1,2*D);
    for i=1:n
        g=[-100,-2*D,5];
        for j=1:D
            g(1)=g(1)+z(i,j)^2-10*cos(2*pi*z(i,j))+10;
            g(2)=g(2)+z(i,j);
            g(3)=g(3)-z(i,j);
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=sum(100*(z(i,1:end-1).^2-z(i,2:end)).^2+(z(i,1:end-1)-1).^2);
        f(i)=f3+M*(f1+f2);            
    end
elseif test_C==23
%% C23  
    O=data.O2(1:D);
    if D==2
        M1=data.C02_M_2;
    elseif D==10
        M1=data.C02_M_10;
    elseif D==30
         M1=data.C02_M_30;
    elseif D==50
         M1=data.C02_M_50;
    elseif D==100
         M1=data.C02_M_100;
    elseif D==300
         M1=data.C02_M_300;
    elseif D==500
         M1=data.C02_M_500;
    end
    f=zeros(1,n); 
    z=(M1*(x-O)')';
    h=zeros(1,2*D);
    for i=1:n
        g=1;
        r=-4;
        for j=1:D
            if j==1
               g=g-abs(z(i,j));
            else
               g=g+z(i,j)^2;
            end
            r=r+z(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f4=-20*exp(-0.2*sqrt(sum(z(i,:).^2)/D))+20-exp(sum(cos(2*pi*z(i,:)))/D)+exp(1);
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==24
%% C24  
    O=data.O2(1:D);
    if D==2
        M1=data.C02_M_2;
    elseif D==10
        M1=data.C02_M_10;
    elseif D==30
         M1=data.C02_M_30;
    elseif D==50
         M1=data.C02_M_50;
    elseif D==100
         M1=data.C02_M_100;
    elseif D==300
         M1=data.C02_M_300;
    elseif D==500
         M1=data.C02_M_500;
    end
    f=zeros(1,n);
    z=(M1*(x-O)')';
    h=zeros(1,2*D);
    for i=1:n
        g=-100*D;
        f4=max(abs(z(i,:))); 
        r=cos(f4)+sin(f4);
        for j=1:D
            g=g+z(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==25
%%  C25  
    O=data.O2(1:D);
    if D==2
        M1=data.C02_M_2;
    elseif D==10
        M1=data.C02_M_10;
    elseif D==30
         M1=data.C02_M_30;
    elseif D==50
         M1=data.C02_M_50;
    elseif D==100
         M1=data.C02_M_100;
    elseif D==300
         M1=data.C02_M_300;
    elseif D==500
         M1=data.C02_M_500;
    end
    f=zeros(1,n); 
    z=(M1*(x-O)')';
    h=zeros(1,2*D);
    for i=1:n
        g=-100*D;
        f4=sum(abs(z(i,:)));  
        r=(cos(f4)+sin(f4))^2-exp(cos(f4)+sin(f4))-1+exp(1);
        for j=1:D
            g=g+z(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==26
%% C26 
    O=data.O2(1:D);
    if D==2
        M1=data.C02_M_2;
    elseif D==10
        M1=data.C02_M_10;
    elseif D==30
         M1=data.C02_M_30;
    elseif D==50
         M1=data.C02_M_50;
    elseif D==100
         M1=data.C02_M_100;
    elseif D==300
         M1=data.C02_M_300;
    elseif D==500
         M1=data.C02_M_500;
    end
    f=zeros(1,n); 
    y=x-O;
    z=(M1*y')';
    h=zeros(1,2*D);
    for i=1:n
        g=1;
        r=-4*D;
        for j=1:D
            s=0;
            for k=1:D
                if j~=k
                    s=s+z(i,j)^2;
                end
            end
            g=g-sign(abs(z(i,j))-s-1);
            r=r+z(i,j)^2;
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f4=sum(z(i,:).^2)/4000+1-prod(cos(z(i,:)./sqrt(1:D)));
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==27
%% C27 
    O=data.O2(1:D);
    if D==2
        M1=data.C02_M_2;
    elseif D==10
        M1=data.C02_M_10;
    elseif D==30
         M1=data.C02_M_30;
    elseif D==50
         M1=data.C02_M_50;
    elseif D==100
         M1=data.C02_M_100;
    elseif D==300
         M1=data.C02_M_300;
    elseif D==500
         M1=data.C02_M_500;
    end
    f=zeros(1,n); 
    y=x-O;
    y=(M1*y')';
    h=zeros(1,2*D);
    z=zeros(n,D);
    for i=1:n
        g=[1,-100*D];
        r=0;
        for j=1:D
            if abs(y(i,j))<0.5
                z(i,j)=y(i,j);
            else
                z(i,j)=0.5*round(2*y(i,j));
            end
            g(1)=g(1)-abs(y(i,j));
            g(2)=g(2)+y(i,j)^2;
            if j<=D-1
               r=r+100*(y(i,j)^2-y(i,j+1))^2;
            end
            h(j)=x(i,j)+100;
            h(D+j)=100-x(i,j);    
        end
        r=r+prod(sin(pi*(y(i,:)-1)).^2);
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=0;
        for j=1:length(r)
            if abs(r(j))<=ES
                r(j)=0;
            end
            f3=f3+r(j)^2;
        end
        f4=sum(z(i,:).^2-10*cos(2*pi*z(i,:))+10);
        f(i)=f4+M*(f1+f2+f3);            
    end
elseif test_C==28
%% C28  
    O=data.O28(1:D);
    if D==2
        M1=data.C28_M_2;
    elseif D==10
        M1=data.C28_M_10;
    elseif D==30
         M1=data.C28_M_30;
    elseif D==50
         M1=data.C28_M_50;
    elseif D==100
         M1=data.C28_M_100;
    elseif D==300
         M1=data.C28_M_300;
    elseif D==500
         M1=data.C28_M_500;
    end
    f=zeros(1,n); 
    y=x-O;
    z=(M1*y')';
    h=zeros(1,2*D);
    for i=1:n
        g=[(D-1)*10/exp(-5),-0.5*D];
        for j=1:D
            if j<=D-1
               g(1)=g(1)-10*exp(-0.2*sqrt(z(i,j)^2+z(i,j+1)^2));
            end
            g(2)=g(2)+sin(2*z(i,j))^2;
            h(j)=x(i,j)+50;
            h(D+j)=50-x(i,j);    
        end
        k=g-0;
        f1=0;
        for j=1:length(h)
            if h(j)>=0
               h(j)=0;
            end
            f1=f1+h(j)^2;
        end
        f2=0;
        for j=1:length(k)
            if k(j)<=0
                k(j)=0;
            end
            f2=f2+k(j)^2;
        end
        f3=sum(sqrt(abs(z(i,:)))+2*sin(z(i,:).^3));
        f(i)=f3+M*(f1+f2);            
    end
elseif test_C==29
%% Optimization of reducer 
I=5;L1=28;L2=32;K=1.3;P=280;n1=1000; 
for i=1:n
    xx=x(i,:);
    h(1)=xx(1)-5;
    h(2)=15-xx(1);
    h(3)=xx(2)-15;
    h(4)=30-xx(2);
    h(5)=xx(3);
    h(6)=1-xx(3);
    h(7)=xx(4)-15;
    h(8)=35-xx(4);
    h(9)=xx(5)-5;
    h(10)=15-xx(5);
    h(11)=xx(6)-5;
    h(12)=15-xx(6);
    g(1)=17-xx(2);
    g(2)=xx(2)*xx(3)-150/I;
    g(3)=16-xx(1)/(xx(3)+eps);
    g(4)=xx(1)/xx(3)-35;
    g(5)=0.2-xx(3);
    g(6)=10-xx(5);
    g(7)=xx(5)-15;
    g(8)=13-xx(6);
    g(9)=xx(6)-20;
    g(10)=xx(1)+0.5*xx(6)+4-xx(4);
    g(11)=65475.148/(xx(2)*xx(3)+eps)*sqrt(P*K*(I+1)/(I*xx(1)*n1))-855;
    g(12)=19100*K*P/(n1*xx(1)*xx(2)*xx(3)*(0.169+0.006666*xx(2)-0.0000854*(xx(2)^2))+eps)-261;
    g(13)=19100*K*P/(n1*xx(1)*xx(2)*xx(3)*(0.2824+0.0003539*I*xx(2)-0.000001576*(i^2)*(xx(2)^2))+eps)-213;
    g(14)=0.1355*P*(xx(4)^3)/(n1*xx(2)*xx(3)*xx(5)^4)-0.003*xx(4);
    g(15)=10163.1*P*xx(4)/(n1*xx(2)*xx(3)*xx(5)^3+eps)*sqrt(1+0.297*(xx(2)^2)*(xx(3)^2)/(xx(4)^2+eps))-55;
    g(16)=10163.1*P*xx(4)/(n1*xx(2)*xx(3)*xx(6)^3+eps)*sqrt(1+7.425*(xx(2)^2)*(xx(3)^2)/(xx(4)^2+eps))-55;
    f1=0;
    f2=0;
    for j=1:length(h)
        if h(j)>=0
            h(j)=0;
        end
        f1=f1+h(j)^2;
    end
    for j=1:length(g)
        if g(j)<=0
            g(j)=0;
        end
        f2=f2+g(j)^2; 
    end
    ff=pi/4*((1-0.8*I+0.2*I^2)*xx(1)*(xx(2)^2)*(xx(3)^2)+1.048*xx(1)*xx(5)^2-3.048*xx(1)*(xx(6)^2)+(16*I+16*I^2)*xx(1)*xx(2)*xx(3)^2+xx(4)*xx(5)^2+xx(4)*xx(6)^2+ ...
            L1*xx(5)^2+L2*xx(6)^2-160*xx(1)*xx(3)^2+2.56*I*xx(1)*xx(2)*xx(3)*xx(6)-25.6*xx(1)*xx(3)*xx(6));
    f(i)=-ff-M*f1-M*f2; 
end
end
end

