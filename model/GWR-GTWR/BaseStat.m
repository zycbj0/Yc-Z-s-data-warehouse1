function Stat = BaseStat(SizeX,Y,PredictY)
% 利用估测值和实际值进行误差分析。
% Input:PredictY:估测值,矩阵或向量
%       Y:实际值,向量
% Output:Stat：误差分析结果 MSE,R2,R2adj,RMSE,SSE,SST,RSS,RSE,

[numRows, numColumns] = size(PredictY);
if numRows==1
    numRows=numColumns;
    PredictY=PredictY';
    Y=Y'
end

% 计算剩余误差平方和(the sum of squared errors)
Stat.SSE = dot((PredictY-Y),(PredictY-Y));
% 计算均方误差
Stat.MSE = Stat.SSE/numRows;   % minus减法
Stat.RMSE = sqrt(Stat.MSE);
% 计算均方误差
Stat.MAE=sum(abs(PredictY-Y))/numRows;
% 离差平方和SSD，有点地方为SST
Stat.SSD = sum(bsxfun(@minus, Y, mean(Y, 1)).^2);%总体平方和TSS
Stat.SST = dot((Y-mean(Y)),(Y-mean(Y)));
% 回归平方和SSR，Sum of squares of the regression，即预测数据与原始数据均值之差的平方和,ESS
Stat.SSR = sum(bsxfun(@minus, PredictY, mean(Y, 1)).^2);
% 计算相关指数，相关指数则是用来判断曲线相关的密切程度，线性情况下为决定系数，相关系数的平方 
Stat.R2 = 1-Stat.SSE./Stat.SSD; 
Stat.R2adj = 1- (numRows-1)/(numRows-SizeX-1)*(1-Stat.R2);
% Residual standard error标准化残差:残差的平方和除以(残差个数-1)的平方根
Stat.RSE=sqrt(Stat.SSE/(numRows-1));
% Residual sum of squares,残差平方和
Stat.RSS = dot((PredictY-Y),(PredictY-Y));