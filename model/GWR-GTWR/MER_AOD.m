clc;
clear;
%提供训练集和测试集数据
TrainPath='D:\学习\文件一\气溶胶处理\1.xlsx';
TestPath='D:\学习\文件一\气溶胶处理\1月.xlsx';
OutPath='D:\学习\文件一\气溶胶处理\测试';
Traindata=readtable(TrainPath);
Testdata=readtable(TestPath);

%处理训练集数据
M2=table2array(Traindata(:,'merra'));
Mod=table2array(Traindata(:,'myd'));
[n,m]=size(M2);
XOne = [ones(n,1),M2];%构建X矩阵
Y=Mod;%构建Y真值
%回归预测，b为参数
[BI,bint,r,rint,stats] = regress(Y,XOne);

%处理测试集，主要是构建X矩阵
TestM2=table2array(Testdata(:,'merra'));
[tn,tm]=size(TestM2);
TXOne = [ones(tn,1),TestM2];%构建X矩阵
TY=TXOne*BI;%AOD拟合结果

%结果输出
header ={'fid', 'PAOD'};
fid=table2array(Traindata(:,'fid'));
Wdata=[fid,TY];
xlswrite(OutPath,header,'sheet1','A1');
xlswrite(OutPath,Wdata,'sheet1','A2');




