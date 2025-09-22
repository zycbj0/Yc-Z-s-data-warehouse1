clc;
clear;
%输入数据
path='E:\学习\文件一\输出结果\训练集系\1.xlsx';
% path1='E:\学习\文件一\过程集\12.xlsx';

%读取数据
% XFieldName={'pm10','so2','o3','co','no2','dewp','dir','slp','spd','temp','vsb','aod'};
XFieldName={'XGB'};
YFieldName={'pm25'};
% UVTFieldName={'lng','lat','date'};
UVTFieldName={'xgbgwr','xgbgtwr','gwr'};
id={'gtwr'};
TrainDataNorm  = GetDataByFieldName( path,XFieldName,YFieldName,UVTFieldName,id);
% TestDataNorm  = GetDataByFieldName( path2,XFieldName,YFieldName,UVTFieldName,id );

[n,m]= size(TrainDataNorm.XOne);
Stat_XGBgwr = BaseStat(m,TrainDataNorm.Y,TrainDataNorm.u);
Stat_XGBgtwr = BaseStat(m,TrainDataNorm.Y,TrainDataNorm.v);
Stat_GWR = BaseStat(m,TrainDataNorm.Y,TrainDataNorm.t);
Stat_GTWR = BaseStat(m,TrainDataNorm.Y,TrainDataNorm.id);
Stat_XGBoost = BaseStat(m,TrainDataNorm.Y,TrainDataNorm.XOne(:,2));

z11=Stat_XGBgwr.R2adj;
z12=Stat_XGBgwr.RMSE;
z13=Stat_XGBgwr.MAE;
z21=Stat_XGBgtwr.R2adj;
z22=Stat_XGBgtwr.RMSE;
z23=Stat_XGBgtwr.MAE;
z31=Stat_XGBoost.R2adj;
z32=Stat_XGBoost.RMSE;
z33=Stat_XGBoost.MAE;
z41=Stat_GWR.R2adj;
z42=Stat_GWR.RMSE;
z43=Stat_GWR.MAE;
z51=Stat_GTWR.R2adj;
z52=Stat_GTWR.RMSE;
z53=Stat_GTWR.MAE;









