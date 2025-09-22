function ForwardOutput = ForwardStepByAIC( gwrdata, fun )
%ForwardStepByAIC 前向选择法选择特征变量
%输入： gwrdata 数据集合
%输入： fun 核函数
%中间变量： S 选中特征变量集合
%中间变量： SNO 选中特征变量集合序号
%中间变量： H 备选特征变量集合
%输出： ForwardOutput AIC迭代值、选中特征变量序号、选中的特征变量

[numRows, numColumns]=size(gwrdata.x);
NO=[1:numColumns];
H = gwrdata.x;
tem.y = gwrdata.y;
tem.u = gwrdata.u;
tem.v = gwrdata.v;
S=[];
SNO=[];
minAIC=inf;
for i=1:numColumns
    [num] = size(H,2);    
    for j=1:num        %已选择的特征变量与每一个特征变量组合，求AIC
        tem.x = [S , H(:,j)];   
        tem.xone = [ones(numRows,1),tem.x];  
        bandwidth = GetBandByCV(tem,fun);
        AIC(i,j) = GetAICbyGWR(bandwidth,tem,[tem.x,tem.u,tem.v],fun);
        AIC(AIC==0)=inf;
    end
    %当前循环中AIC最小值对应的变量。
     [posRow,posCol]=find(AIC(i,:)==min(AIC(i,:)));
    temAIC =AIC(i,posCol(1));
    if( (minAIC - temAIC) >3 )
        minAIC = temAIC;
        S=[S,H(:,posCol)];
        SNO=[SNO,NO(1,posCol)];%每一轮中选中了哪些变量；
        
        %  ********* 更新备选变量集合   *********  
        if(posCol==1)           %当选中第一个变量时，备选特征变量集合为2：全集
            H = H(:,2:num);
            NO = NO(1,2:num);
        else                   
            if(posCol==num)        %当选中最后一个变量时，备选特征变量集合为1：最后-1
                H = H(:,1:posCol-1);
                NO = NO(1,1:posCol-1);
            else                        %当选中中间一个变量时，备选特征变量集合为去掉
                H = [H(:,1:posCol-1),H(:,posCol+1:num)];
                NO = [NO(:,1:posCol-1),NO(:,posCol+1:num)];
            end
        end
    else
        break; 
    end;        
end
ForwardOutput.AIC = AIC;
ForwardOutput.SNO = SNO;
ForwardOutput.SX = S;
