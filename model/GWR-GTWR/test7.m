clc;
clear;
%输入数据
path1='E:\学习\文件一\训练集\2.xlsx';
% path2='E:\学习\文件一\测试集\1.xlsx';


%读取数据
%XFieldName={'pm10','so2','o3','co','no2','dewp','dir','slp','spd','temp','vsb','aod'};
XFieldName={'pm10','so2','o3','co','no2','dewp','dir','slp','spd','temp','vsb','aod'};
YFieldName={'pm25'};
UVTFieldName={'lng','lat','date'};
id={'fid'};
TrainDataNorm  = GetDataByFieldName( path1,XFieldName,YFieldName,UVTFieldName,id );
% TestDataNorm  = GetDataByFieldName( path2,XFieldName,YFieldName,UVTFieldName,id );

%选择核函数类型，包括gauss和bisquare两种.定义带宽和时间因子
funcType='bisquare';
band=4.5;
Miu=0.1;
A=[];
B=[];
C=[];
R1=0;
R2=0;

[n,m]= size(TrainDataNorm.XOne);
%产生10个fold，即indices里有等比例的1-10
indices = crossvalind('KFold',n,10);
for i=1:10
    %逻辑判断，每次循环选取一个fold作为测试集; 
    test=(indices==i);
    %取test的补集作为训练集，即剩下的9个fold
    train=~test;
    % data_train=TrainDataNorm(train,:);
    data_train.XOne=TrainDataNorm.XOne(train,:);
    data_train.Y=TrainDataNorm.Y(train, :);
    data_train.u=TrainDataNorm.u(train,:);
    data_train.v=TrainDataNorm.v(train,:);
    data_train.t=TrainDataNorm.t(train,:);
    data_train.id=TrainDataNorm.id(train,:);
    %以上得到的数都为逻辑值，用与样本集的选取 
    % label_train=TrainDataNorm(train,:); 
    %label为样本类别标签，同样选取相应的训练集 
    % data_test=TrainDataNorm(test,:); 
    data_test.XOne=TrainDataNorm.XOne(test,:);
    data_test.Y=TrainDataNorm.Y(test, :);
    data_test.u=TrainDataNorm.u(test,:);
    data_test.v=TrainDataNorm.v(test,:);
    data_test.t=TrainDataNorm.t(test,:);
    data_test.id=TrainDataNorm.id(test,:);
    %同理选取测试集的样本和标签 
    % label_test=TrainDataNorm(test,:); 


    %调用GWR方法，GTWRFixedStat用于统计模型的各类评价参数
    [AIC_GWR{i},predictValue_GWR]  = GWRFixedAIC( band,data_train,funcType);

    % 调用GTWR方法
    [AIC_GTWR{i},predictValue_GTWR] = GTWRFixedAIC( band,data_train,funcType,Miu);

    [PrGWRY] = GWRFixedPY( data_train,data_test,funcType,band);
    [A]=[A;PrGWRY];
    [C]=[C;data_test.Y];
    [PrGTWRY] = GTWRFixedPY( data_train,data_test,funcType,band,Miu);
    [B]=[B;PrGTWRY];
    
end

Stat_GWR = BaseStat(m,C,A);
Stat_GTWR = BaseStat(m,C,B);









