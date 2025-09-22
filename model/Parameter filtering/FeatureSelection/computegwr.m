function predictValues = computegwr(bandWidth,gwrdata,predict,funcType)
    [nRows, nColumns] = size(predict);
    instX= [ones(nRows, 1), predict(:, 1:nColumns-2)];
    % 计算当前点与其他点之间的距离
    distances = pdist2(predict(:, nColumns-1 : nColumns), [gwrdata.u gwrdata.v] , 'euclidean');
    switch funcType
        case 'gauss'
            weight = exp(-(distances./bandWidth).^2);        
        case 'bisquare'
            weight = (1-(distances./bandWidth).^2).^2;
            index = find(distances > bandWidth);
            weight(index) = 0;
    end   
    
    for i = 1 : nRows
        W=weight(i, :);
        temp=matmul(gwrdata.xone',W);
        multipleWeight1 = temp*gwrdata.xone;
        predictValues(i, 1) = instX(i, :)*pinv(multipleWeight1)*temp*gwrdata.y;
    end
end

 