function BackStepOutput = BackStepForGTWR( gwrdata, fun,band,Miu )
%BackStepForGTWR GTWR后向剔除法选择特征变量
%输入： gwrdata 数据集合
%输入： fun 核函数
%中间变量： Selections 选中特征变量集合
%中间变量： DeleteNumbers 删除特征变量集合序号
%中间变量： Alternative 备选特征变量集合
%输出： BackStepOutput AIC迭代值、删除特征变量序号、选中的特征变量

[numRows, numColumns]=size(gwrdata.X);
DeleteNumbers=[1:numColumns];
Alternative = gwrdata.X;
tem.Y = gwrdata.Y;
tem.u = gwrdata.u;
tem.v = gwrdata.v;
tem.t=gwrdata.t;
Selections=gwrdata.X;
DeleteNumbers=[];
minAIC=inf;
for i=1:numColumns
    [num] = size(Selections,2);    
    %剔除一个特征变量，计算AIC
    for j=1:num    
        tem.X=[];
        tem.XOne=[];
        if(j==1)
            tem.X = Selections(:,2:num);
        else
            if(j==num)
                tem.X = Selections(:,1:num-1);
            else
                tem.X = [Selections(:,1:j-1),Selections(:,j+1:num)];
            end
        end
        tem.XOne = [ones(numRows,1),tem.X];  
        %bandwidth = GetBandByCV(tem,fun);
        AIC(i,j) = GTWRFixedAIC( band,tem,fun,Miu);        
        AIC(AIC==0)=inf;
    end
    %当前循环中AIC最小值对应的变量。
     [posRow,posCol]=find(AIC(i,:)==min(AIC(i,:)));
    temAIC =AIC(i,posCol(1));
    
    %如果全局AIC比当前AIC大3，说明该删除该变量
    if( (minAIC - temAIC) >3 )
        minAIC = temAIC;    
        if (size(Selections,2)==1)
            break;
        else
        % 更新选中特征变量集合、删除特征变量的Number
        if(posCol==1)
            Selections = Selections(:,2:num);
            DeleteNumbers = [DeleteNumbers,posCol];
        else
            if(posCol==num)
                Selections = Selections(:,1:posCol-1);
                DeleteNumbers = [DeleteNumbers,posCol];
            else
                Selections = [Selections(:,1:posCol-1),Selections(:,posCol+1:num)];
                DeleteNumbers = [DeleteNumbers,posCol];
            end
        end
        end
    else
        break; 
    end;        
end
BackStepOutput.AIC = AIC;
BackStepOutput.SNO = DeleteNumbers;
BackStepOutput.SX = Selections;
end
