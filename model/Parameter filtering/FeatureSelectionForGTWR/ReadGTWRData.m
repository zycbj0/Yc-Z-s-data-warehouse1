% function [ dataNorm ] = ReadGTWRData( path,fileName )
% % IsChangXiShu 表示是否是常系数
% %Xa、Xb、UVT、Y
%     X =[xlsread([path,fileName],'x')]; 
%     UVT =[xlsread([path,fileName],'uvt')]; 
%     Y =[xlsread([path,fileName],'y')]; 
% 
%      [nRows, nColumns]=size( X );
%     dataNorm.X=X;
%     dataNorm.XOne=[ones(nRows,1),X];
%     dataNorm.Y=Y;
%     dataNorm.u=UVT(:,1);
%     dataNorm.v=UVT(:,2);
%     dataNorm.t=UVT(:,3);
% end


function  [ dataNorm ]  = ReadGTWRData( path,XFieldName,YFieldName,UVTFieldName,id )
%按照字段名称获取数据
%   此处显示详细说明
  T=readtable(path);

  X = T{:, XFieldName};
  [n,m]=size(X);
  dataNorm.XOne = [ones(n,1),X];

  dataNorm.Y=T{:, YFieldName};
  UVT=T{:, UVTFieldName};
  dataNorm.u = UVT(:,1);
  dataNorm.v = UVT(:,2);
  dataNorm.t = UVT(:,3);

  dataNorm.id = T{:, id};
end

