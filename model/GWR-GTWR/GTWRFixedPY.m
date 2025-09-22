function [PredictY] = GTWRFixedPY( TrainDataNorm,TestDataNorm,Function,Bandwidth,Miu)
    % 运用Gauss/Bisquare函数法计算固定型GWR的y值
    % 输入:Bandwidth
    % 输入:训练样本,TrainDataNorm
    % 输出:预测样本，TestDataNorm
    % 核函数类型：Function

    [nRows, nColumns] = size(TestDataNorm.XOne);  
    distances= pdist2([TestDataNorm.u TestDataNorm.v Miu*TestDataNorm.t], [TrainDataNorm.u TrainDataNorm.v Miu*TrainDataNorm.t] , 'euclidean');
  
    switch Function
        case 'gauss'
            weight = exp(-(distances./Bandwidth).^2);        
        case 'bisquare'
            weight = (1-(distances./Bandwidth).^2).^2;
            index = distances > Bandwidth;
            weight(index) = 0;
    end
        for i = 1 : nRows
        W1=weight(i, :);
        temp=matmul(TrainDataNorm.XOne',W1); 
        multipleWeight1 = temp*TrainDataNorm.XOne;
        infiniteMatrix1=eye(size(multipleWeight1,2))*(1000*eps);
        PredictY(i,1)=TestDataNorm.XOne(i, :)*pinv(multipleWeight1+infiniteMatrix1)*temp*TrainDataNorm.Y;      
        end  
end
 