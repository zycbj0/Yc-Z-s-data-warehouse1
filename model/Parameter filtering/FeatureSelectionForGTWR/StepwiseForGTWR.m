function StepwiseOutput = StepwiseForGTWR( gwrdata, fun,band,Miu )
%StepwiseOutput GTWR逐步剔除法选择特征变量
%输入： gwrdata 数据集合
%输入： fun 核函数
%中间变量： Selections 选中特征变量集合
%中间变量： DeleteNumbers 删除特征变量集合序号
%中间变量： Alternative 备选特征变量集合
%输出： BackStepOutput AIC迭代值、删除特征变量序号、选中的特征变量

[numRows, numColumns]=size(gwrdata.X);
NO=[1:numColumns-2];
tem.Y = gwrdata.Y;
tem.u = gwrdata.u;
tem.v = gwrdata.v;
tem.t = gwrdata.t;
Seletions=gwrdata.X(:,1:2);
Alternative = gwrdata.X(:,3:numColumns);
SeletionNumber=[];
DeleteNumbers=[];
minAIC=inf;
AICOut=[];
if(numColumns>=2)   %两个以上的特征变量才能执行选择
    for i=1:numColumns-2
        tem.X=[];
        tem.XOne=[];
        [num] = size(Alternative,2);  %计算备选特征变量个数
        sAIC=[];
        for j=1:num                   %对每一个备选特征变量，与已选组合，计算AIC
            tem.X=[Seletions,Alternative(:,j)];
            tem.XOne = [ones(numRows,1),tem.X]; 
           % [bandwidth,Miu] = GetBandandMiu(tem,fun);
            sAIC(i,j) = GTWRFixedAIC( band,tem,fun,Miu);
            sAIC(sAIC==0)=inf;
        end                 
     [posRow,posCol]=find(sAIC(i,:)==min(sAIC(i,:)));  %计算当前循环中AIC最小值
      AICOut=[AICOut,sAIC(i,:)];               
     temAIC =sAIC(i,posCol(1));
    if( (minAIC - temAIC) >3 )  %如果相差3以上，选入变量，否则结束。
        minAIC = temAIC;
        Seletions=[Seletions,Alternative(:,posCol)];  %更新已选择特征变量集合；
        SeletionNumber=[SeletionNumber,NO(1,posCol)]; %记录本轮选中了哪个变量；        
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
        %选入变量后，对选中变量进行逐个剔除
        SeleNum = size(Seletions,2);
        tem.X=[];
        tem.XOne=[];
        dAIC=[];
        for k=1:SeleNum
            if(j==1)
                tem.X = Seletions(:,2:SeleNum);                
            else
                if(j==SeleNum)
                    tem.X = Seletions(:,1:SeleNum-1);
                else
                    tem.X = [Seletions(:,1:k-1),Seletions(:,k+1:SeleNum)];
                end
            end
        tem.XOne = [ones(numRows,1),tem.X];  
        dAIC(i,k) =  GTWRFixedAIC( band,tem,fun,Miu);
        dAIC(dAIC==0)=inf;
        end         
        %计算本轮AIC最小值
        [posRow,posCol]=find(dAIC(i,:)==min(dAIC(i,:)));
        temAIC =dAIC(i,posCol(1)); 
        AICOut = [AICOut,dAIC(i,:)];
      %如果全局AIC比当前AIC大3，说明该删除该变量
         if( (minAIC - temAIC) >3 )
             minAIC = temAIC;      
        % 更新选中特征变量集合、删除特征变量的Number
        if(posCol==1)
            Seletions = Seletions(:,2:SeleNum);
            DeleteNumbers = [DeleteNumbers,posCol];
        else
            if(posCol==SeleNum)
                Seletions = Seletions(:,1:posCol-1);
                DeleteNumbers = [DeleteNumbers,posCol];
            else
                Seletions = [Seletions(:,1:posCol-1),Seletions(:,posCol+1:SeleNum)];
                DeleteNumbers = [DeleteNumbers,posCol];
            end
        end
    else
        continue; 
    end;          
        
    else
        break;
    end
    end
    
else
   end
StepwiseOutput.Seletions=Seletions;
StepwiseOutput.SeletionNumber=SeletionNumber;
StepwiseOutput.DeleteNumbers=DeleteNumbers;
StepwiseOutput.AICOut=AICOut;
end

