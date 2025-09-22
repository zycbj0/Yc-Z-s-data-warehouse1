% 启动程序
clc;
clear;

path = 'E:\学习\文件一\训练集\1.xlsx';
% fileName = 'CHJZXY_GTWR.xls'; 
TrainDataNorm = ReadGTWRData( path,XFieldName,YFieldName,UVTFieldName,id );

% Bandwidth =10000:10000:100000;
% Miu =1:1:16;
% for i =1:size(Miu,2)
%     for j = 1:size(Bandwidth,2)
%         [AIC1(i,j)] = GTWRFixedAIC( Bandwidth(j),TrainDataNorm,'gauss',Miu(i));
%     end
% end
%  minAIC1 = min(min(AIC1))
%  [a1,b1]=find(AIC1==minAIC1);
%  band1 = Bandwidth(b1);
%  m1=Miu(a1);
% [PredictY,BI,Pvalue,AIC,Sigma] = GTWRFixedStat( TrainDataNorm,'gauss',band1,m1);
% Stat = BaseStat(7,TrainDataNorm.Y,PredictY);
% imagesc(AIC1);
% colorbar;
% [PredictY,BI,Pvalue,AIC,Sigma] = GTWRFixedStat( TrainDataNorm,'gauss',120000,5);
% Stat = BaseStat(7,TrainDataNorm.Y,PredictY);

 ForwardOutput = ForwardForGTWR( TrainDataNorm,'gauss',10000000,1  );
 BackStepOutput = BackStepForGTWR( TrainDataNorm, 'gauss',100000,5);
StepwiseOutput = StepwiseForGTWR( TrainDataNorm, 'gauss',200000,5 );

