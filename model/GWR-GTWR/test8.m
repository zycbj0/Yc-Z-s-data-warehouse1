clc;
clear;
%输入数据
path1='E:\学习\文件一\训练集\spring.xlsx';
% path2='E:\学习\文件一\测试集\1.xlsx';


%读取数据
XFieldName={'pm10','so2','o3','co','no2','dewp','dir','slp','spd','temp','vsb','aod'};
% XFieldName={'pm10','so2','o3','co','no2','dir','slp','spd','temp','vsb','aod'};
YFieldName={'pm25'};
UVTFieldName={'lng','lat','date'};
id={'fid'};
TrainDataNorm  = GetDataByFieldName( path1,XFieldName,YFieldName,UVTFieldName,id );
% TestDataNorm  = GetDataByFieldName( path2,XFieldName,YFieldName,UVTFieldName,id );

%选择核函数类型，包括gauss和bisquare两种.定义带宽和时间因子
funcType='bisquare';
band=3.5;
Miu=0.3;
A=[];
B=[];
C=[];
R1=0;
R2=0;
R3=0;
R4=0;
R5=0;
R6=0;
[n,m]= size(TrainDataNorm.XOne);

for j=1:10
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
    
    
        % %调用GWR方法，GTWRFixedStat用于统计模型的各类评价参数
        % [AIC_GWR(i),predictValue_GWR]  = GWRFixedAIC( band,data_train,funcType);
        % 
        % % 调用GTWR方法
        % [AIC_GTWR_cut,predictValue_GTWR] = GTWRFixedAIC( band,data_train,funcType,Miu);
        % AIC_GTWR(i)=AIC_GTWR_cut;
        % 
        % [PrGWRY_cut] = GWRFixedPY( data_train,data_test,funcType,band);
        % PrGWRY(i)=PrGWRY_cut;
        % [PrGTWRY_cut] = GTWRFixedPY( data_train,data_test,funcType,band,Miu);
        % PrGTWRY(i)=PrGTWRY_cut;
        % 
        % Stat_GWR_cut = BaseStat(m,data_test.Y,PrGWRY(i));
        % Stat_GWR(i)=Stat_GWR_cut;
        % Stat_GTWR_cut = BaseStat(m,data_test.Y,PrGTWRY(i));
        % Stat_GTWR(i)=Stat_GTWR_cut;
    
    
        %调用GWR方法，GTWRFixedStat用于统计模型的各类评价参数
        [AIC_GWR{i},predictValue_GWR]  = GWRFixedAIC( band,data_train,funcType);
    
        % 调用GTWR方法
        [AIC_GTWR{i},predictValue_GTWR] = GTWRFixedAIC( band,data_train,funcType,Miu);
    
        [PrGWRY{i}] = GWRFixedPY( data_train,data_test,funcType,band);
        [PrGTWRY{i}] = GTWRFixedPY( data_train,data_test,funcType,band,Miu);
    
        Stat_GWR{i} = BaseStat(m,data_test.Y,PrGWRY{i});
        Stat_GTWR{i} = BaseStat(m,data_test.Y,PrGTWRY{i});
    
        R1=R1+Stat_GWR{i}.R2adj;
        R2=R2+Stat_GTWR{i}.R2adj;
        R3=R3+Stat_GWR{i}.RMSE;
        R4=R4+Stat_GTWR{i}.RMSE;
        R5=R5+Stat_GWR{i}.MAE;
        R6=R6+Stat_GTWR{i}.MAE;
       
        
    end
end

R1=R1/100
R2=R2/100
R3=R3/100
R4=R4/100
R5=R5/100
R6=R6/100










