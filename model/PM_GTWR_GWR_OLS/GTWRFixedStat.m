function [PredictY,BI,Pvalue,AIC,CV,Sigma,S] = GTWRFixedStat( TrainDataNorm,Function,Bandwidth,Miu)
    % 运用Gauss/Bisquare函数法计算固定型GWR的 AIC值
    % 输入:训练样本,TrainDataNorm
    % 核函数类型：Function
    % 输入:Bandwidth

    [nRows, nColumns] = size(TrainDataNorm.X);
    % 计算当前点与其他点之间的距离 
    for i = 1 : nRows        
        distances2(:,i) = ((TrainDataNorm.u - TrainDataNorm.u(i,1)).^2 +  (TrainDataNorm.v-TrainDataNorm.v(i,1)).^2) + Miu*(TrainDataNorm.t - TrainDataNorm.t(i,1)).^2 ;
        distances(:,i) = sqrt(distances2(:,i));    
    end
    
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
%         W1(1,i)=0;
        temp=matmul(TrainDataNorm.XOne',W1); 
        multipleWeight1 = temp*TrainDataNorm.XOne;
        infiniteMatrix1=eye(size(multipleWeight1,2))*(1000*eps);         
        S(i,:)= TrainDataNorm.XOne(i, :)*pinv(multipleWeight1+infiniteMatrix1)*temp;
        BI(i,:)=pinv(multipleWeight1+infiniteMatrix1)*temp*TrainDataNorm.Y;
        PredictY(i, 1) = S(i,:)*TrainDataNorm.Y;
    end     
    e=PredictY-TrainDataNorm.Y;
    [n,k]=size(TrainDataNorm.X);
    sige = (e'*e)/(n-k-1);
    
    for i = 1 : nRows
        W1=weight(i, :);
        temp=matmul(TrainDataNorm.XOne',W1); 
        multipleWeight1 = temp*TrainDataNorm.XOne;
        infiniteMatrix1=eye(size(multipleWeight1,2))*(1000*eps);
        xpxi=pinv(multipleWeight1+infiniteMatrix1);
        sdb = sqrt(sige*diag(xpxi));
        ssave(i,:) = sdb'; 
    end  
    Pvalue = BI./ssave;
    RSS=TrainDataNorm.Y'*(eye(nRows)-S)'*(eye(nRows)-S)*TrainDataNorm.Y;
    sigma2=RSS/(nRows-trace(S));
    Sigma = sqrt(sigma2);
    temp1=(nRows+trace(S))/(nRows-2-trace(S));
    AIC=2*nRows*log(Sigma)+nRows*log(2*pi)+nRows*temp1;
    CV=dot(TrainDataNorm.Y-PredictY,TrainDataNorm.Y-PredictY)/nRows;
end
 