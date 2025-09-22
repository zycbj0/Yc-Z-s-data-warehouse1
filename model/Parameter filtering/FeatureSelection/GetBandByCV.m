function band = GetBandByCV( gwrdata, funType )
%UNTITLED 此处显示有关此函数的摘要
%   此处显示详细说明

[n,m]  = size(gwrdata.xone);
% x = label(:,1:m-3);
% x = [ones(n,1),x];
% u = label(:,m-2);
% v = label(:,m-1);
% y = label(:,m);
 x = gwrdata.x;
 y = gwrdata.y;
 u = gwrdata.u;
 v = gwrdata.v;
 

 distances = pdist2([u v] , [u v] , 'euclidean');
  maxValue=max(max(distances));
 distances(distances==0)=inf;
 minValue=min(min(distances));
 interval=(maxValue-minValue)/200;
for cir=1:100
    bandWidth(cir,1) = minValue + cir * interval;
for i = 1:n
    xCunt = x(i,:);
    xYu = x;
    xYu(i,:) = [];
    
    uCunt = u(i,:);
    uYu = u;
    uYu(i,:) = [];
    
    vCunt =v(i,:);
    vYu =v;
    vYu(i,:) = [];
    
    yCunt = y(i,:);
    yYu = y;
    yYu(i,:) = [];
    
    cunt = [xCunt,uCunt,vCunt];

    %
    presentData.x=xYu;
    presentData.y = yYu;
    presentData.u=uYu;
    presentData.v=vYu;
    presentData.xone = [ones(n-1,1),xYu];
    
    pridictValues = computegwr(bandWidth(cir,1),presentData , cunt, funType);    
    instanceY(i,cir) = pridictValues;
    
end
    cv(cir) = sqrt((y-instanceY(:,cir))'*(y-instanceY(:,cir))/n);
end
    id=find(cv==min(cv));
    band =  minValue + id * interval;
end

