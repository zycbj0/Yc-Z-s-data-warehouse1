function [ ForwardOutput ] = ForwardForGTWR( gwrdata,fun,band,Miu )
%ForwardForGTWR GTWR前向选择法选择特征变量
%输入： gwrdata 数据集合
%输入： fun 核函数
%中间变量： Seletiongs 选中特征变量集合
%中间变量： SeletionNOs 选中特征变量集合序号
%中间变量： Alternative 备选特征变量集合
%输出： ForwardOutput AIC迭代值、选中特征变量序号、选中的特征变量

[numRows, numColumns]=size(gwrdata.X);
NO=[1:numColumns];
Alternative = gwrdata.X;
tem.Y = gwrdata.Y;
tem.u = gwrdata.u;
tem.v = gwrdata.v;
tem.t = gwrdata.t;
Seletions=[];
SeletionNob=[];
minAIC=inf;
for i=1:numColumns
    [num] = size(Alternative,2);    
    for j=1:num        %已选择的特征变量与每一个特征变量组合，求AIC
        tem.X = [Seletions , Alternative(:,j)];   
        tem.XOne = [ones(numRows,1),tem.X];  
        %[bandwidth,Miu] = GetBandandMiu(tem,fun);
        AIC(i,j) = GTWRFixedAIC( band,tem,fun,Miu);
        AIC(AIC==0)=inf;
    end
    %当前循环中AIC最小值对应的变量。
     [posRow,posCol]=find(AIC(i,:)==min(AIC(i,:)));
    temAIC =AIC(i,posCol(1));
    if( (minAIC - temAIC) >3 )
        minAIC = temAIC;
        Seletions=[Seletions,Alternative(:,posCol)];
        SeletionNob=[SeletionNob,NO(1,posCol)];%每一轮中选中了哪些变量；
        
        %  ********* 更新备选变量集合   *********  
        if(posCol==1)           %当选中第一个变量时，备选特征变量集合为2：全集
            Alternative = Alternative(:,2:num);
            NO = NO(1,2:num);
        else                   
            if(posCol==num)        %当选中最后一个变量时，备选特征变量集合为1：最后-1
                Alternative = Alternative(:,1:posCol-1);
                NO = NO(1,1:posCol-1);
            else                        %当选中中间一个变量时，备选特征变量集合为去掉
                Alternative = [Alternative(:,1:posCol-1),Alternative(:,posCol+1:num)];
                NO = [NO(:,1:posCol-1),NO(:,posCol+1:num)];
            end
        end
    else
        break; 
    end;        
end
ForwardOutput.AIC = AIC;
ForwardOutput.SNO = SeletionNob;
ForwardOutput.SX = Seletions;
end