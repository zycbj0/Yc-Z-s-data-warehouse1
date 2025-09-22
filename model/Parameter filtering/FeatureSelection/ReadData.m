% function gwrdata=ReadData(path)
% 
% 
%     x=xlsread([path],'x');
%     gwrdata.y=xlsread([path],'y');
% 
% 
%     [n m] = size(x);
%     gwrdata.x = x(:,1:m-2);
%     gwrdata.xone = [ones(n,1),gwrdata.x];
%     gwrdata.u = x(:,m-1);
%     gwrdata.v = x(:,1);
% 
% end

function  gwrdata  = ReadData( path,XFieldName,YFieldName,UVTFieldName,id )
%按照字段名称获取数据
%   此处显示详细说明
  T=readtable(path);
  gwrdata.x =T{:, XFieldName};
  [n,m]=size(gwrdata.x);
  gwrdata.XOne = [ones(n,1),gwrdata.x];
  gwrdata.Y=T{:, YFieldName};
  UVT=T{:, UVTFieldName};
  gwrdata.u = UVT(:,1);
  gwrdata.v = UVT(:,2);
  gwrdata.t = UVT(:,3);
  gwrdata.id = T{:, id};
end










