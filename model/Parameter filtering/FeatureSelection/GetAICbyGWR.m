function AIC = GetAICbyGWR(bandWidth,gwrdata,pridict,funcType)
    % 运用高斯函数法计算y值
    % 输入:带宽bandWidth，自变量x,因变量y,横坐标u,纵坐标v
    % 输入： 观测值instanceX,即[x,u,v]
    % 输出：预测值instanceY
    %解析instanceX
    [nRows, nColumns] = size(pridict);
    instX= [ones(nRows, 1), pridict(:, 1:nColumns-2)];
    % 计算当前点与其他点之间的距离
    distances = pdist2(pridict(:, nColumns-1 : nColumns), [gwrdata.u gwrdata.v] , 'euclidean');
    switch funcType
        case 'gauss'
            weight = exp(-(distances./bandWidth).^2);        
        case 'bisquare'
            weight = (1-(distances./bandWidth).^2).^2;
            index = find(distances > bandWidth);
            weight(index) = 0;
    end   
    for i = 1 : nRows
%         W = diag(weight(i, :));
%         multipleWeight = gwrdata.xone'*W*gwrdata.xone;
%         infiniteMatrix = eye(size(multipleWeight, 2))*(1000*eps);    % prevent singular xpx matrix
%         % pridictValues(i, 1) = instX(i, :)*((multipleWeight+infiniteMatrix)\gwrdata.xone')*W*gwrdata.y;
%         pridictValues(i, 1) = instX(i, :)*pinv(multipleWeight+infiniteMatrix)*gwrdata.xone'*W*gwrdata.y;    
        % 下面为加速矩阵求逆计算的代码  
        % 缩减W1矩阵大小
        W1=weight(i, :);
        temp=matmul(gwrdata.xone',W1);
        multipleWeight1 = temp*gwrdata.xone;
        infiniteMatrix1 = eye(size(multipleWeight1, 2))*(1000*eps);    % prevent singular xpx matrix
        % pridictValues(i, 1) = instX(i, :)*((multipleWeight+infiniteMatrix)\gwrdata.xone')*W*gwrdata.y;
        S(i,:)= instX(i, :)*pinv(multipleWeight1+infiniteMatrix1)*temp;
        predictValue(i, 1) = S(i,:)*gwrdata.y;
    end

%计算AIC  
[n,m] = size(gwrdata.x);
RSS=gwrdata.y'*(eye(n)-S)'*(eye(n)-S)*gwrdata.y;
sigma=RSS/(n-trace(S));
temp=(n+trace(S))/(n-2-trace(S));
AIC=2*n*log(sigma)+n*log(2*pi)+n*temp;


 