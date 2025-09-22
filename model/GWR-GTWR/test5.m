clc;
clear;
%输入数据
path1='E:\学习\文件一\过程\残差结果\B3';
path2='E:\学习\文件一\过程\残差半月集\9a.xlsx';
path3='E:\学习\文件一\过程\残差半月集\9b.xlsx';
path4='E:\学习\文件一\过程\残差半月集\10a.xlsx';
path5='E:\学习\文件一\过程\残差半月集\10b.xlsx';
path6='E:\学习\文件一\过程\残差半月集\11a.xlsx';
path7='E:\学习\文件一\过程\残差半月集\11b.xlsx';


%读取数据
%XFieldName={'pm10','so2','o3','co','no2','dewp','dir','slp','spd','temp','vsb','aod'};
XFieldName={'pm10','so2','o3','co','no2','dir','slp','spd','temp','vsb','aod'};
YFieldName={'cancha'};
UVTFieldName={'lng','lat','date'};
id={'fid'};
TrainDataNorm  = GetDataByFieldName( path1,XFieldName,YFieldName,UVTFieldName,id );
TestDataNorm  = GetDataByFieldName( path2,XFieldName,YFieldName,UVTFieldName,id );
TestDataNorm2  = GetDataByFieldName( path3,XFieldName,YFieldName,UVTFieldName,id );
TestDataNorm3  = GetDataByFieldName( path4,XFieldName,YFieldName,UVTFieldName,id );
TestDataNorm4  = GetDataByFieldName( path5,XFieldName,YFieldName,UVTFieldName,id );
TestDataNorm5  = GetDataByFieldName( path6,XFieldName,YFieldName,UVTFieldName,id );
TestDataNorm6  = GetDataByFieldName( path7,XFieldName,YFieldName,UVTFieldName,id );

%选择核函数类型，包括gauss和bisquare两种.定义带宽和时间因子
funcType='bisquare';
band=2;
Miu=0.1;
% A=[];

%调用GWR方法，GTWRFixedStat用于统计模型的各类评价参数
[AIC_GWR,predictValue_GWR]  = GWRFixedAIC( band,TrainDataNorm,funcType);

% [AIC_GWR,predictValue_GWR]  = GWRFixedAIC( 0.5,TrainDataNorm,funcType);
% [AIC_GWR1,predictValue_GWR1]  = GWRFixedAIC( 1,TrainDataNorm,funcType);
% [AIC_GWR10,predictValue_GWR10]  = GWRFixedAIC( 1.5,TrainDataNorm,funcType);
% [AIC_GWR11,predictValue_GWR11]  = GWRFixedAIC( 2,TrainDataNorm,funcType);
% [AIC_GWR2,predictValue_GWR2]  = GWRFixedAIC( 2.5,TrainDataNorm,funcType);
% [AIC_GWR3,predictValue_GWR3]  = GWRFixedAIC( 3,TrainDataNorm,funcType);
% [AIC_GWR4,predictValue_GWR4]  = GWRFixedAIC( 3.5,TrainDataNorm,funcType);
% [AIC_GWR5,predictValue_GWR5]  = GWRFixedAIC( 4,TrainDataNorm,funcType);
% [AIC_GWR6,predictValue_GWR6]  = GWRFixedAIC( 4.5,TrainDataNorm,funcType);
% [AIC_GWR7,predictValue_GWR7]  = GWRFixedAIC( 5,TrainDataNorm,funcType);
% [AIC_GWR8,predictValue_GWR8]  = GWRFixedAIC( 5.5,TrainDataNorm,funcType);
% [AIC_GWR9,predictValue_GWR9]  = GWRFixedAIC( 6,TrainDataNorm,funcType);

% [AIC_GWR0,predictValue_GWR0]  = GWRFixedAIC( 0.1,TrainDataNorm,funcType);
% [AIC_GWR100,predictValue_GWR100]  = GWRFixedAIC( 0.2,TrainDataNorm,funcType);
% [AIC_GWR20,predictValue_GWR20]  = GWRFixedAIC( 0.3,TrainDataNorm,funcType);
% [AIC_GWR30,predictValue_GWR30]  = GWRFixedAIC( 0.4,TrainDataNorm,funcType);
% [AIC_GWR40,predictValue_GWR40]  = GWRFixedAIC( 0.6,TrainDataNorm,funcType);
% [AIC_GWR50,predictValue_GWR50]  = GWRFixedAIC( 0.7,TrainDataNorm,funcType);
% [AIC_GWR60,predictValue_GWR60]  = GWRFixedAIC( 0.8,TrainDataNorm,funcType);
% [AIC_GWR70,predictValue_GWR70]  = GWRFixedAIC( 0.9,TrainDataNorm,funcType);

% [AIC_GWR,predictValue_GWR]  = GWRFixedAIC( 0.16,TrainDataNorm,funcType);
% [AIC_GWR1,predictValue_GWR1]  = GWRFixedAIC( 0.17,TrainDataNorm,funcType);
% [AIC_GWR2,predictValue_GWR2]  = GWRFixedAIC( 0.18,TrainDataNorm,funcType);
% [AIC_GWR3,predictValue_GWR3]  = GWRFixedAIC( 0.19,TrainDataNorm,funcType);
% [AIC_GWR4,predictValue_GWR4]  = GWRFixedAIC( 0.21,TrainDataNorm,funcType);
% [AIC_GWR5,predictValue_GWR5]  = GWRFixedAIC( 0.22,TrainDataNorm,funcType);
% [AIC_GWR6,predictValue_GWR6]  = GWRFixedAIC( 0.23,TrainDataNorm,funcType);
% [AIC_GWR7,predictValue_GWR7]  = GWRFixedAIC( 0.24,TrainDataNorm,funcType);
% [AIC_GWR8,predictValue_GWR8]  = GWRFixedAIC( 0.25,TrainDataNorm,funcType);
% [AIC_GWR9,predictValue_GWR9]  = GWRFixedAIC( 0.26,TrainDataNorm,funcType);

% for i=0:1:11
%     [A(i,1),predictValue_GWR]  = GWRFixedAIC( band,TrainDataNorm,funcType);
%     band=band+0.5;
% end    

% 调用GTWR方法
[AIC_GTWR,predictValue_GTWR] = GTWRFixedAIC( band,TrainDataNorm,funcType,Miu);

% [AIC_GTWR,predictValue_GTWR] = GTWRFixedAIC( band,TrainDataNorm,funcType,0.001);
% [AIC_GTWR1,predictValue_GTWR1] = GTWRFixedAIC( band,TrainDataNorm,funcType,0.01);
% [AIC_GTWR2,predictValue_GTWR2] = GTWRFixedAIC( band,TrainDataNorm,funcType,0.1);
% [AIC_GTWR3,predictValue_GTWR3] = GTWRFixedAIC( band,TrainDataNorm,funcType,1);
% [AIC_GTWR4,predictValue_GTWR4] = GTWRFixedAIC( band,TrainDataNorm,funcType,10);
% [AIC_GTWR5,predictValue_GTWR5] = GTWRFixedAIC( band,TrainDataNorm,funcType,100);
% [AIC_GTWR6,predictValue_GTWR6] = GTWRFixedAIC( band,TrainDataNorm,funcType,1000);
% [AIC_GTWR7,predictValue_GTWR7] = GTWRFixedAIC( band,TrainDataNorm,funcType,5);
% [AIC_GTWR8,predictValue_GTWR8] = GTWRFixedAIC( band,TrainDataNorm,funcType,6);
% [AIC_GTWR9,predictValue_GTWR9] = GTWRFixedAIC( band,TrainDataNorm,funcType,7);


% [AIC_GTWR,predictValue_GTWR] = GTWRFixedAIC( band,TrainDataNorm,funcType,3.4);
% [AIC_GTWR1,predictValue_GTWR1] = GTWRFixedAIC( band,TrainDataNorm,funcType,3.5);
% [AIC_GTWR2,predictValue_GTWR2] = GTWRFixedAIC( band,TrainDataNorm,funcType,3.6);
% [AIC_GTWR3,predictValue_GTWR3] = GTWRFixedAIC( band,TrainDataNorm,funcType,3.7);
% [AIC_GTWR4,predictValue_GTWR4] = GTWRFixedAIC( band,TrainDataNorm,funcType,3.8);
% [AIC_GTWR5,predictValue_GTWR5] = GTWRFixedAIC( band,TrainDataNorm,funcType,3.9);
% [AIC_GTWR6,predictValue_GTWR6] = GTWRFixedAIC( band,TrainDataNorm,funcType,4.1);
% [AIC_GTWR7,predictValue_GTWR7] = GTWRFixedAIC( band,TrainDataNorm,funcType,4.2);
% [AIC_GTWR8,predictValue_GTWR8] = GTWRFixedAIC( band,TrainDataNorm,funcType,4.3);
% [AIC_GTWR9,predictValue_GTWR9] = GTWRFixedAIC( band,TrainDataNorm,funcType,4.4);

% [AIC_GTWR,predictValue_GTWR] = GTWRFixedAIC( band,TrainDataNorm,funcType,0.21);
% [AIC_GTWR1,predictValue_GTWR1] = GTWRFixedAIC( band,TrainDataNorm,funcType,0.22);
% [AIC_GTWR2,predictValue_GTWR2] = GTWRFixedAIC( band,TrainDataNorm,funcType,0.23);
% [AIC_GTWR3,predictValue_GTWR3] = GTWRFixedAIC( band,TrainDataNorm,funcType,0.24);
% [AIC_GTWR4,predictValue_GTWR4] = GTWRFixedAIC( band,TrainDataNorm,funcType,140);
% [AIC_GTWR5,predictValue_GTWR5] = GTWRFixedAIC( band,TrainDataNorm,funcType,150);
% [AIC_GTWR6,predictValue_GTWR6] = GTWRFixedAIC( band,TrainDataNorm,funcType,160);
% [AIC_GTWR7,predictValue_GTWR7] = GTWRFixedAIC( band,TrainDataNorm,funcType,170);
% [AIC_GTWR8,predictValue_GTWR8] = GTWRFixedAIC( band,TrainDataNorm,funcType,180);
% [AIC_GTWR9,predictValue_GTWR9] = GTWRFixedAIC( band,TrainDataNorm,funcType,190);

[n,m]= size(TrainDataNorm.XOne);
Stat_GWR = BaseStat(m,TrainDataNorm.Y,predictValue_GWR);
Stat_GTWR = BaseStat(m,TrainDataNorm.Y,predictValue_GTWR);

% [PrGWRY] = GWRFixedPY( TrainDataNorm,TestDataNorm,funcType,band)
[PrGTWRY] = GTWRFixedPY( TrainDataNorm,TestDataNorm,funcType,band,Miu)

% [PrGWRY2] = GWRFixedPY( TrainDataNorm,TestDataNorm2,funcType,band)
[PrGTWRY2] = GTWRFixedPY( TrainDataNorm,TestDataNorm2,funcType,band,Miu)

% [PrGWRY3] = GWRFixedPY( TrainDataNorm,TestDataNorm3,funcType,band)
[PrGTWRY3] = GTWRFixedPY( TrainDataNorm,TestDataNorm3,funcType,band,Miu)

% [PrGWRY4] = GWRFixedPY( TrainDataNorm,TestDataNorm4,funcType,band)
[PrGTWRY4] = GTWRFixedPY( TrainDataNorm,TestDataNorm4,funcType,band,Miu)

% [PrGWRY5] = GWRFixedPY( TrainDataNorm,TestDataNorm5,funcType,band)
[PrGTWRY5] = GTWRFixedPY( TrainDataNorm,TestDataNorm5,funcType,band,Miu)

% [PrGWRY6] = GWRFixedPY( TrainDataNorm,TestDataNorm5,funcType,band)
[PrGTWRY6] = GTWRFixedPY( TrainDataNorm,TestDataNorm6,funcType,band,Miu)









