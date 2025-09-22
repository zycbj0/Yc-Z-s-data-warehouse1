function [AIC,predictValue] = GTWRFixedAIC( Bandwidth,TrainDataNorm,Function,Miu)
    % 运用Gauss/Bisquare函数法计算固定型GWR的 AIC值
    % 输入:训练样本,TrainDataNorm
    % 核函数类型：Function
    % 输入:Bandwidth

    [nRows, nColumns] = size(TrainDataNorm.XOne);
    % 计算当前点与其他点之间的距离    
    distance=pdist([TrainDataNorm.u , TrainDataNorm.v ,Miu*TrainDataNorm.t]);
    distances = squareform(distance);
    switch Function
        case 'gauss'
            weight = exp(-(distances./Bandwidth).^2);        
        case 'bisquare'
            weight = (1-(distances./Bandwidth).^2).^2;
            index = find(distances > Bandwidth);
            weight(index) = 0;
    end    
    for i = 1 : nRows
        W1=weight(i, :);
        temp=matmul(TrainDataNorm.XOne',W1); 
        multipleWeight1 = temp*TrainDataNorm.XOne;
        infiniteMatrix1=eye(size(multipleWeight1,2))*(1000*eps);         
        S(i,:)= TrainDataNorm.XOne(i, :)*pinv(multipleWeight1+infiniteMatrix1)*temp;
        predictValue(i, 1) = S(i,:)*TrainDataNorm.Y;
        
    end  
sigma2 = (TrainDataNorm.Y - predictValue)'*(TrainDataNorm.Y - predictValue)/(nRows - 2*trace(S) + trace(S'*S));
sigma = sqrt(sigma2);
temp1=(nRows+trace(S))/(nRows-2-trace(S));
AIC=2*nRows*log(sigma)+nRows*log(2*pi)+nRows*temp1;
end
 