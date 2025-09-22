function dataNorm=ReadGTWRData(path)
%--------¶ÁÈ¡MGTWRÊý¾Ý-------------
    
    data =[xlsread([path],'2020')];
    Y=data(:,3);
    XAir =data(:,4);
    XMete =data(:, 5:6);
    XAOD =data(:,7);
    
    [n m] = size(XAir);  
    dataNorm.X = [XAir,XMete,XAOD];
    dataNorm.XOne = [ones(n,1),dataNorm.X];
    dataNorm.Y = data(:,3);
    dataNorm.u =data(:,8);
    dataNorm.v =data(:,9);
    dataNorm.t =data(:,10);
    %dataNorm.id= xlsread([path],'sj_num');
end












