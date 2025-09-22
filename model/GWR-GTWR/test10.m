clc;
clear;
%输入数据

path1='E:\学习\文件一\输出结果\训练集系\7.xlsx';
% path2='E:\学习\文件一\输出结果\测试集系\12.xlsx';

%读取数据
%XFieldName={'pm10','so2','o3','co','no2','dewp','dir','slp','spd','temp','vsb','aod'};

% XFieldName={'pm10','dewp','o3','co','so2','temp','no2','vsb','aod','dir','spd'};  % 1月
% XFieldName={'pm10','co','so2','vsb','dir','no2','o3','temp','spd'};  % 2月
% XFieldName={'vsb','pm10','temp','co','so2','spd','dewp','slp','aod'};  % 3月
% XFieldName={'vsb','co','pm10','so2','no2','o3','temp','dir','dewp','slp','spd'};  % 4月
% XFieldName={'co','pm10','vsb','temp','so2','no2','o3','dewp','spd','slp','aod','dir'};  % 5月
% XFieldName={'co','pm10','vsb','so2','temp','slp','o3','dir','dewp','aod','spd','no2'};  % 6月
XFieldName={'vsb','pm10','co','o3','no2','temp','so2'};  % 7月
% XFieldName={'pm10','vsb','co','so2','dir','no2','o3'};  % 8月
% XFieldName={'pm10','vsb','co','so2','dewp','no2'};  % 9月
% XFieldName={'pm10','dewp','co','o3','so2','no2','spd','vsb','slp','dir','temp','aod'};  % 10月
% XFieldName={'pm10','vsb','co','so2','no2','o3','temp','dewp','aod','slp','dir'};  % 11月
% XFieldName={'pm10','dewp','co','vsb','temp','dir','spd','no2','so2','slp','o3'};  % 12月
% XFieldName={'vsb','pm10','co','dewp','temp','no2','o3','so2','spd'};  % 春季
% XFieldName={'vsb','pm10','co','temp','dewp','o3'};  % 夏季
% XFieldName={'pm10','temp','co','so2','no2','o3','slp','dir'};  % 秋季
% XFieldName={'pm10','dewp','o3','co','temp','so2','spd','vsb'};  % 冬季

% YFieldName={'pm25'};
YFieldName={'cancha','pm25','XGB'};
UVTFieldName={'lng','lat','date'};
id={'fid'};
TrainDataNorm  = GetDataByFieldName2( path1,XFieldName,YFieldName,UVTFieldName,id );
% TestDataNorm  = GetDataByFieldName2( path2,XFieldName,YFieldName,UVTFieldName,id );

%选择核函数类型，包括gauss和bisquare两种.定义带宽和时间因子
funcType='bisquare';
% min_band=1.7;
% min_Miu=0.1;

% 筛选带宽
% [band,AIC,Chart]=GWR_set(min_band,TrainDataNorm,funcType);
band=1.7;
Miu=0.1;

% 筛选时间因子
% [Miu,mAIC,mChart]=GTWR_set(band,min_Miu,TrainDataNorm,funcType);

% 十折交叉验证
foad10stat_GWR = foad10_GWR2(band,TrainDataNorm,funcType);
foad10stat_GTWR = foad10_GTWR2(band,Miu,TrainDataNorm,funcType);





















