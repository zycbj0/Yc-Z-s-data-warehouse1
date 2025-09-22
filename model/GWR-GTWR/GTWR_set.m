function [Miu,mAIC,mChart]=GTWR_set(band,min_Miu,TrainDataNorm,funcType)
%UNTITLED3 此处显示有关此函数的摘要
%   此处显示详细说明
tem=100000000000000000000000000;
j=0.1;
for i=1:1:30
    [A(i,2),] = GTWRFixedAIC( band,TrainDataNorm,funcType,min_Miu);
    A(i,1)=min_Miu;
    if(A(i,2)<tem)
        tem=A(i,2);
        j=A(i,1);
    end
    min_Miu=min_Miu+0.1;
end    
Miu=j;
mAIC=tem;
mChart=A;

end