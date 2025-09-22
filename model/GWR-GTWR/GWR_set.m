function [band,AIC,Chart] = GWR_set(min_band,TrainDataNorm,funcType)
%UNTITLED 此处显示有关此函数的摘要
%   此处显示详细说明
tem=100000000000000000000000000;
j=1.7;
for i=1:1:46
    [A(i,2),]  = GWRFixedAIC( min_band,TrainDataNorm,funcType);
    A(i,1)=min_band;
    if(A(i,2)<tem)
        tem=A(i,2);
        j=A(i,1);
    end
    min_band=min_band+0.1;
end    
band = j;
AIC=tem;
Chart=A;
end


