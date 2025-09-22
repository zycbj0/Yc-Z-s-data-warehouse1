function foad10stat_GWR2 = foad10_GWR2(band,TrainDataNorm,funcType)
%UNTITLED5 此处显示有关此函数的摘要
%   此处显示详细说明

R1=0;
R2=0;
R3=0;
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
        data_train.y2=TrainDataNorm.y2(train, :);
        data_train.y3=TrainDataNorm.y3(train, :);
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
        data_test.y2=TrainDataNorm.y2(test, :);
        data_test.y3=TrainDataNorm.y3(test, :);
        data_test.u=TrainDataNorm.u(test,:);
        data_test.v=TrainDataNorm.v(test,:);
        data_test.t=TrainDataNorm.t(test,:);
        data_test.id=TrainDataNorm.id(test,:);

         %调用GWR方法，GTWRFixedStat用于统计模型的各类评价参数
        [AIC_GWR{i},predictValue_GWR]  = GWRFixedAIC( band,data_train,funcType);


        [PrGWRY{i}] = GWRFixedPY( data_train,data_test,funcType,band);
        
        
        Stat_GWR{i} = BaseStat(m,data_test.y2,PrGWRY{i}+data_test.y3);


        R1=R1+Stat_GWR{i}.R2adj;
        R2=R2+Stat_GWR{i}.RMSE;
        R3=R3+Stat_GWR{i}.MAE;
       
    end
foad10stat_GWR2.R2=R1/100;
foad10stat_GWR2.RMSE=R2/100;
foad10stat_GWR2.MAE=R3/100;
end







