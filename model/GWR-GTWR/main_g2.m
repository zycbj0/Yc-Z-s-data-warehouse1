clc;
clear;
%测试带宽和时间因子
band=[1.9,1.9,1.9,1.69,1.76,1.9,1.48,1.55,1.83,1.83];
tao =[0.208,0.287,0.366,0.208,0.208,0.366,0.129,0.129,0.208,0.287];
for j = 2
  idj =num2str(j);
  path1='D:\MATLAB\SCI_MGTWR\SimData\data';
  funcType='gauss';
for i=1:10
    idi =num2str(i);    
path =[path1,idi,'\data',idj,'.xls'];
dataNorm.X=[];
dataNorm.Y=[];
dataNorm.XOne=[];
dataNorm.Xa=[];            
dataNorm.Xb = [];
dataNorm.XaOne=[];            
dataNorm.XbOne = [];
dataNorm.u=[];
dataNorm.v=[];
dataNorm.t=[];
dataNorm=ReadGTWRData(path);
[PredictY,BI,Pvalue,AIC,CV,Sigma,S] = GTWRFixedStat( dataNorm,funcType,band(i),tao(i));
Stat = BaseStat(3,dataNorm.Y,PredictY);
outputStat=[Stat.MSE,Stat.R2,Stat.R2adj,Stat.RSS,CV,AIC,];
wirtePath ='D:\Matlab\SCI_MGTWR\SimData\result\stat.xls';
  switch i
      case 1
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','A3:A2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','A3:A2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','A3:A2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','A3:A2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','B2:B7');
      case 2
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','B3:B2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','B3:B2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','B3:B2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','B3:B2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','C2:C7');
      case 3
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','C3:C2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','C3:C2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','C3:C2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','C3:C2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','D2:D7');
      case 4
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','D3:D2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','D3:D2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','D3:D2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','D3:D2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','E2:E7');
      case 5
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','E3:E2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','E3:E2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','E3:E2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','E3:E2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','F2:F7');
      case 6
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','F3:F2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','F3:F2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','F3:F2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','F3:F2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','G2:G7');
      case 7
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','G3:G2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','G3:G2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','G3:G2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','G3:G2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','H2:H7');
      case 8
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','H3:H2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','H3:H2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','H3:H2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','H3:H2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','I2:I7');
      case 9
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','I3:I2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','I3:I2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','I3:I2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','I3:I2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','J2:J7');          
      case 10
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G2','J3:J2199');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G2','J3:J2199');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G2','J3:J2199');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G2','J3:J2199');
          xlswrite(wirtePath,outputStat','GTWR_S_G2','K2:K7');          
  end
end
end