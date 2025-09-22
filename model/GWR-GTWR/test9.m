clc;
clear;
%输入数据
path1='E:\学习\文件一\训练集\2.xlsx';
% path2='E:\学习\文件一\测试集\2.xlsx';
path2='E:\学习\文件一\测试\suoyoudian.csv';

XFieldName={'pm10','so2','o3','co','no2','dewp','dir','slp','spd','temp','vsb','aod'};
YFieldName={'pm25'};
UVTFieldName={'lng','lat','date'};
id={'fid'};
TrainDataNorm  = GetDataByFieldName( path1,XFieldName,YFieldName,UVTFieldName,id );
TestDataNorm  = GetDataByFieldName( path2,XFieldName,YFieldName,UVTFieldName,id );


distances = pdist2([TrainDataNorm.u TrainDataNorm.v], [TestDataNorm.u TestDataNorm.v] , 'euclidean');





