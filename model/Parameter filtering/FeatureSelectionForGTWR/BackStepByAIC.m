function BackStepOutput = BackStepByAIC( gwrdata, fun )
%BackStepOutput 后向剔除法选择特征变量
%输入： gwrdata 数据集合
%输入： fun 核函数
%中间变量： S 选中特征变量集合
%中间变量： SNO 删除特征变量集合序号
%中间变量： H 备选特征变量集合
%输出： BackStepOutput AIC迭代值、删除特征变量序号、选中的特征变量

[numRows, numColumns]=size(gwrdata.x);
NO=[1:numColumns];
H = gwrdata.x;
tem.y = gwrdata.y;
tem.u = gwrdata.u;
tem.v = gwrdata.v;
S=gwrdata.x;
SNO=[];
maxAIC=inf;
for i=1:numColumns
    [num] = size(S,2);    
    %剔除一个特征变量，计算AIC
    for j=1:num        
        if(j==1)
            tem.x = S(:,2:num);
        else
            if(j==num)
                tem.x = S(:,1:num-1);
            else
                tem.x = [S(:,1:j-1),S(:,j+1:num)];
            end
        end
        tem.xone = [ones(numRows,1),tem.x];  
        bandwidth = GetBandByCV(tem,fun);
        AIC(i,j) = GetAICbyGWR(bandwidth,tem,[tem.x,tem.u,tem.v],fun);
        AIC(AIC==0)=inf;
    end
    %当前循环中AIC最小值对应的变量。
     [posRow,posCol]=find(AIC(i,:)==min(AIC(i,:)));
    temAIC =AIC(i,posCol(1));
    
    %如果全局AIC比当前AIC大3，说明该删除该变量
    if( (maxAIC - temAIC) >3 )
        maxAIC = temAIC;      
        % 更新选中特征变量集合、删除特征变量的Number
        if(posCol==1)
            S = S(:,2:num);
            NO = NO(1,2:num);
        else
            if(posCol==num)
                S = S(:,1:posCol-1);
                NO = NO(1,1:posCol-1);
            else
                S = [S(:,1:posCol-1),S(:,posCol+1:num)];
                NO = [NO(:,1:posCol-1),NO(:,posCol+1:num)];
            end
        end
    else
        break; 
    end;        
end
BackStepOutput.AIC = AIC;
BackStepOutput.SNO = NO;
BackStepOutput.SX = S;
end
