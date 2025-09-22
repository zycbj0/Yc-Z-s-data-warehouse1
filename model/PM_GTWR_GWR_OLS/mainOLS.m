clc;
clear;
%输入数据
path='D:\wangyan\数据(GWR)\共线性检验\TrainDataNorm\春\2022.xls';

%读取数据
dataNorm=ReadGTWRData(path);

%多元线性回归
[b,bint,r,rint,stats] = regress(dataNorm.Y,dataNorm.XOne);
%计算模型的预测值
Y_pred=dataNorm.XOne*b;

residuals=dataNorm.Y-Y_pred;
%计算残差
absolute_errors=abs(dataNorm.Y-Y_pred);
%计算绝对误差
MAE=mean(absolute_errors);
MSE=mean(residuals.^2);
RMSE=sqrt(MSE);


