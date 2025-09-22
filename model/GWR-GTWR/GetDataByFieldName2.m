function  dataNorm  = GetDataByFieldName2( path,XFieldName,YFieldName,UVTFieldName,id )
%按照字段名称获取数据
%   此处显示详细说明
  T=readtable(path);

  X = T{:, XFieldName};
  [n,m]=size(X);
  dataNorm.XOne = [ones(n,1),X];
  
  
  Yn=T{:, YFieldName};
  dataNorm.Y=Yn(:,1);
  dataNorm.y2=Yn(:,2);
  dataNorm.y3=Yn(:,3);

  UVT=T{:, UVTFieldName};
  dataNorm.u = UVT(:,1);
  dataNorm.v = UVT(:,2);
  dataNorm.t = UVT(:,3);
  
  dataNorm.id = T{:, id};
end