function [S,BI,RSS,SIGMA2] = GWRbyGauss(bandWidth,y,x,u,v)
% 运用高斯函数法进行GWR计算
% 输入:带宽bandWidth，自变量x,因变量y,横坐标u,纵坐标v
% 输出：返回帽子矩阵S，系数矩阵BI，残差平方和RSS,方差SIGMA2

% n为观测点个数,k为相关因素个数
[n j] = size(x);

for iter = 1:n
    % 当前点坐标
    currentu=u(iter);
    currentv=v(iter);
    % 计算当前点与其他点之间的距离向量
    dx = u - currentu;
    dy = v - currentv;
    d = sqrt(dx.^2 + dy.^2);    
    for k=1:n
            wt(k)=exp(-(d(k)/bandWidth).^2);
    end
    W=diag(wt);
    S(iter,:)=x(iter,:)*inv(x'*W*x)*x'*W;
    bi(iter,:)=inv(x'*W*x)*x'*W*y;
    yhat=S(iter,:)*y;
end; 
%估值yhat
yhat=S*y
%系数矩阵BI
BI=bi;
%残差平方和RSS
RSS=(eye(n)-S)'*(eye(n)-S);
%方差SIGMA2
SIGMA2=RSS/(n-trace(S));
end