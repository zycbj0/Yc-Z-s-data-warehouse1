% 启动程序
clc;
clear;

% path='E:\学习\文件一\训练集\1.xlsx';   %ChJZHY_Forward_GWR.xls';
path='E:\学习\文件一\输出结果\训练集系\year.xlsx';

% path='E:\学习\文件一\测试\101.xlsx'; 
%path='D:\资料\文献与文档\我的博士论文相关\Matlab\GetData\result\EI\data5.xls';

XFieldName={'pm10','so2','o3','co','no2','dewp','dir','slp','spd','temp','vsb','aod'};
% XFieldName={'pm10','so2','o3','co','no2','dir','slp','spd','temp','vsb','aod'};
YFieldName={'pm25'};
UVTFieldName={'lng','lat','date'};
id={'fid'};
gwrdata  = ReadData( path,XFieldName,YFieldName,UVTFieldName,id );

% gwrdata=ReadData(path);

%前向选择法
tic
ForwardOutput = ForwardStepByAIC( gwrdata, 'gauss' );
%BackOutput = BackStepByAIC( gwrdata, 'gauss' )
toc

%线性逐步回归法
 % stepwise(gwrdata.x,gwrdata.y)
  
