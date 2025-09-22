clc;
clear;
%输入数据
path1='D:\awangyan\大论文数据处理\月份模型数据\TrainDataNorm\2020.3.xlsx';
%path2='D:\wangyan\数据(GWR)\共线性检验\TestDataNorm\春\2022.xls';
%path='D:\MATLAB\SCI_MGTWR\SimData\data\data2.xls';

%读取数据,这里需要做处理，区分GWR\GTWR和OLS 的输入数据；这里是GTWR的数据读取，需要改成GWR的
TrainDataNorm=ReadGTWRData(path1);
%TestDataNorm=ReadGTWRData(path2);

%选择核函数类型，包括gauss和bisquare两种
funcType='bisquare';
Bandwidth=0.5;

%调用GWR方法，GWRFixedStat用于统计模型的各类评价参数
%[PredictY,BI,Pvalue,AIC,Sigma] = GWRFixedStat(TrainDataNorm,funcType,Bandwidth);
%调用GWR方法，GWRFixedAIC用于计算AIC
%[AIC] = GWRFixedAIC( Bandwidth,TrainDataNorm,funcType);
%调用GWR方法，GWRFixedPY用于预测Y值
%[PredictY] = GWRFixedPY( TrainDataNorm,TestDataNorm,funcType,1.18);
[PredictY1] = GWRFixedPY( TrainDataNorm,TrainDataNorm,funcType, Bandwidth);
%统计值函数，用于统计R2等评价指标
Stat = BaseStat(12,TrainDataNorm.Y,PredictY1)


absolute_errors=abs(TrainDataNorm.Y-PredictY1);
%计算绝对误差
MAE=mean(absolute_errors);