% 启动程序
clc;
clear;

path='D:\DataBase\shape\GWR_CS\CHJJJD_Forward_GWR_Data2.xls';%ChJZHY_Forward_GWR.xls';
gwrdata=ReadData(path);

%前向选择法
%ForwardOutput = ForwardStepByAIC( gwrdata, 'gauss' )
%线性逐步回归法
%stepwise(gwrdata.x,gwrdata.y) 

[numRows, numColumns] = size(gwrdata.y);
XnumRows =numRows;
XnumColumns = 5;
%*********        模型一          *************
MO1.x =[ gwrdata.x(:,1),gwrdata.x(:,4),gwrdata.x(:,9),gwrdata.x(:,11)];
MO1.y = gwrdata.y;
MO1.u= gwrdata.u;
MO1.v= gwrdata.v;
MO1.u= gwrdata.u;
MO1.xone = [ones(size(gwrdata.x,1),1),MO1.x];
actualValue=gwrdata.y;
  %多元线性回归
  [ MO1b , MO1bint , MO1r , MO1rint , MO1stats ]=regress ( MO1.y , MO1.xone );
  MO1_OLSRJ2 = 1- (XnumRows/(XnumRows-XnumColumns-1))*(1-MO1stats(1,1));
  
  MO1_OLS_predictValue = MO1.xone * MO1b;
  MO1_OLS_RSS=dot(MO1_OLS_predictValue-gwrdata.y,MO1_OLS_predictValue-gwrdata.y);
  MO1_OLS_AIC = XnumRows*log(MO1_OLS_RSS) + XnumColumns*log(XnumRows)-XnumRows*log(XnumRows);
  %GWR
  MO1bandWidth = GetBandByCV(MO1,'gauss');
  MO1predictValue = computegwr(MO1bandWidth,MO1,[MO1.x,MO1.u,MO1.v],'gauss');
  error1.AIC =  GetAICbyGWR(MO1bandWidth,MO1,[MO1.x,MO1.u,MO1.v],'gauss');
% 计算剩余误差平方和(the sum of squared errors)
error1.SSE=dot((MO1predictValue-gwrdata.y),(MO1predictValue-gwrdata.y));
error1.SST=dot((actualValue-mean(gwrdata.y)),(actualValue-mean(gwrdata.y)));
% 计算均方误差
error1.MSE = error1.SSE/numRows;   % minus减法
%sum((predictedValue - actualValue).^2, 2)/numColumns;
error1.RMSE = sqrt(error1.MSE);
error1.RSquare = 1-error1.SSE./error1.SST; 
% Residual standard error(除以n-p-1)
error1.RSE=sqrt(error1.SSE/(0.05));
% Residual sum of squares,残差平方和
error1.RSS = dot(MO1predictValue-gwrdata.y,MO1predictValue-gwrdata.y);
%调整R2
error1.RSquare_adj = 1- (XnumRows/(XnumRows-XnumColumns-1))*(1-error1.RSquare)


%*********        模型二          *************
MO2.x =[ gwrdata.x(:,1),gwrdata.x(:,3),gwrdata.x(:,5),gwrdata.x(:,11)];
MO2.y = gwrdata.y;
MO2.u= gwrdata.u;
MO2.v= gwrdata.v;
MO2.u= gwrdata.u;
MO2.xone = [ones(size(gwrdata.x,1),1),MO2.x];
 
  %多元线性回归
  [ MO2b , MO2bint ,MO2r , MO2rint , MO2stats ]=regress ( MO2.y , MO2.xone );
  
  MO2_OLSRJ2 = 1- (XnumRows/(XnumRows-XnumColumns-1))*(1-MO2stats(1,1));
  
    
  MO2_OLS_predictValue = MO2.xone * MO2b;
  MO2_OLS_RSS=dot(MO2_OLS_predictValue-gwrdata.y,MO2_OLS_predictValue-gwrdata.y);
  MO2_OLS_AIC = XnumRows*log(MO2_OLS_RSS) + XnumColumns*log(XnumRows)-XnumRows*log(XnumRows);
  %GWR
  MO2bandWidth = GetBandByCV(MO2,'gauss');
  MO2predictValue = computegwr(MO2bandWidth,MO2,[MO2.x,MO2.u,MO2.v],'gauss');
    error2.AIC =  GetAICbyGWR(MO2bandWidth,MO2,[MO2.x,MO2.u,MO2.v],'gauss');
  actualValue = gwrdata.y;
% 计算剩余误差平方和(the sum of squared errors)
error2.SSE=dot((MO2predictValue-actualValue),(MO2predictValue-actualValue));
error2.SST=dot((actualValue-mean(actualValue)),(actualValue-mean(actualValue)));
% 计算均方误差
error2.MSE = error2.SSE/numRows;   % minus减法
%sum((predictedValue - actualValue).^2, 2)/numColumns;
error2.RMSE = sqrt(error2.MSE);
error2.RSquare = 1-error2.SSE./error2.SST; 
% Residual standard error(除以n-p-1)
error2.RSE=sqrt(error2.SSE/(0.05));
% Residual sum of squares,残差平方和
error2.RSS = dot(MO2predictValue-actualValue,MO2predictValue-actualValue);
error2.RSquare_adj = 1- (XnumRows/(XnumRows-XnumColumns-1))*(1-error2.RSquare)


%*********        模型三          *************

MO3.x =[ gwrdata.x(:,1),gwrdata.x(:,3),gwrdata.x(:,5),gwrdata.x(:,8),gwrdata.x(:,10),gwrdata.x(:,11)];
MO3.y = gwrdata.y;
MO3.u= gwrdata.u;
MO3.v= gwrdata.v;
MO3.u= gwrdata.u;
MO3.xone = [ones(size(gwrdata.x,1),1),MO3.x];
 
  %多元线性回归
  [ MO3b , MO3bint ,MO3r , MO3rint , MO3stats ]=regress ( MO3.y , MO3.xone );
  
  MO3_OLSRJ3 = 1- (XnumRows/(XnumRows-XnumColumns-1))*(1-MO3stats(1,1));
  
    
  MO3_OLS_predictValue = MO3.xone * MO3b;
  MO3_OLS_RSS=dot(MO3_OLS_predictValue-gwrdata.y,MO3_OLS_predictValue-gwrdata.y);
  MO3_OLS_AIC = XnumRows*log(MO3_OLS_RSS) + XnumColumns*log(XnumRows)-XnumRows*log(XnumRows);
  %GWR
  MO3bandWidth = GetBandByCV(MO3,'gauss');
  MO3predictValue = computegwr(MO3bandWidth,MO3,[MO3.x,MO3.u,MO3.v],'gauss');
    error3.AIC =  GetAICbyGWR(MO3bandWidth,MO3,[MO3.x,MO3.u,MO3.v],'gauss');
  actualValue = gwrdata.y;
% 计算剩余误差平方和(the sum of squared errors)
error3.SSE=dot((MO3predictValue-actualValue),(MO3predictValue-actualValue));
error3.SST=dot((actualValue-mean(actualValue)),(actualValue-mean(actualValue)));
% 计算均方误差
error3.MSE = error3.SSE/numRows;   % minus减法
%sum((predictedValue - actualValue).^2, 2)/numColumns;
error3.RMSE = sqrt(error3.MSE);
error3.RSquare = 1-error3.SSE./error3.SST; 
% Residual standard error(除以n-p-1)
error3.RSE=sqrt(error3.SSE/(0.05));
% Residual sum of squares,残差平方和
error3.RSS = dot(MO3predictValue-actualValue,MO3predictValue-actualValue);
error3.RSquare_adj = 1- (XnumRows/(XnumRows-XnumColumns-1))*(1-error3.RSquare)