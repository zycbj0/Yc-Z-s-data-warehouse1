function [ cv ] = GetCV( band,gwrdata, pridict,funType )
%UNTITLED5 此处显示有关此函数的摘要
%   此处显示详细说明

    pridictValues = computegwr(band,gwrdata , pridict, funType);    
    instanceY = pridictValues;
    
    cv = sqrt((gwrdata.y-instanceY)'*(gwrdata.y-instanceY)/size(pridict,1));
end

options = optimset('MaxIter',200);
[bdwt,junk,exitflag,output] = fminbnd(@GetCV,minValue,maxValue,options,gwr,[gwr.x,gwr.u,gwr.v],'gauss')

