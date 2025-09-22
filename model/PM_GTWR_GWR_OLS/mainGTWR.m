clc;
clear;
%输入数据
path1='D:\aaa 研二（论文）\大论文\大论文数据\XGBOOST-GTWR模型数据\月份\TrainDataNorm\2020.11.xlsx';
path2='D:\aaa 研二（论文）\大论文\大论文数据\XGBOOST-GTWR模型数据\月份\TestDataNorm\2020.11.xlsx';
%读取数据
TrainDataNorm=ReadGTWRData(path1);
TestDataNorm=ReadGTWRData(path2);
%选择核函数类型，包括gauss和bisquare两种.定义带宽和时间因子
funcType='bisquare';
Bandwidth=2;
Miu=0.01;
%调用GTWR方法，GTWRFixedStat用于统计模型的各类评价参数
%[PredictY,BI,Pvalue,AIC,CV,Sigma,S] = GTWRFixedStat( TrainDataNorm,funcType,Bandwidth, Miu);
%调用GTWR方法，GTWRFixedAIC用于计算AIC
[AIC] =GTWRFixedAIC( Bandwidth,TrainDataNorm,funcType,Miu);
%调用GTWR方法，GTWRFixedPY用于预测Y值
[PredictY1] = GTWRFixedPY( TrainDataNorm,TrainDataNorm,funcType, Bandwidth, Miu);
[PredictY2] = GTWRFixedPY( TrainDataNorm,TestDataNorm,funcType, Bandwidth, Miu);
% 统计值函数，用于统计R2等评价指标
Stat = BaseStat(12,TrainDataNorm.Y,PredictY1)


absolute_errors=abs(TrainDataNorm.Y-PredictY1);
%计算绝对误差
MAE=mean(absolute_errors)

% Y=[TrainDataNorm.Y];
% Y_hat=[PredictY];
% Z=[0:1097];%需要改为预测y值列-1；
% scatter(Y,Y_hat,10,Z,'filled');
% colorbar;
% hold on;
% p=polyfit(Y,Y_hat,1);
% Y_fit=polyval(p,Y);
% plot(Y,Y_fit,'r');
% title('2020  GTWR  春季');
% xlabel('观测值PM2.5（µg/m^3)');
% 
% ylabel('预测值PM2.5（µg/m^3)');
% 
% textbox={'R^2=0.87','RMSE=11.01','MAE=8.25','AIC=0.87'};
% hold off;



