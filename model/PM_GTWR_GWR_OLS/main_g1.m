clc;
clear;
band=[0.409,0.409,0.2095,0.409,0.409,1.0075,0.6085,0.409,0.6085,0.2095];
tao =[0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01];
for j = 1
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
wirtePath ='D:\Matlab\SCI_MGTWR\SimData\result\AIC_GTWR_Stat.xls';
  switch i
      case 1
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','A3:A171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','A3:A171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','A3:A171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','A3:A171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','B2:B7');
      case 2
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','B3:B171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','B3:B171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','B3:B171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','B3:B171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','C2:C7');
      case 3
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','C3:C171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','C3:C171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','C3:C171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','C3:C171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','D2:D7');
      case 4
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','D3:D171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','D3:D171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','D3:D171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','D3:D171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','E2:E7');
      case 5
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','E3:E171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','E3:E171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','E3:E171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','E3:E171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','F2:F7');
      case 6
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','F3:F171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','F3:F171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','F3:F171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','F3:F171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','G2:G7');
      case 7
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','G3:G171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','G3:G171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','G3:G171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','G3:G171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','H2:H7');
      case 8
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','H3:H171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','H3:H171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','H3:H171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','H3:H171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','I2:I7');
      case 9
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','I3:I171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','I3:I171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','I3:I171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','I3:I171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','J2:J7');          
      case 10
          xlswrite(wirtePath,[PredictY],'GTWR_Y_G1','J3:J171');
          xlswrite(wirtePath,[BI(:,1)],'GTWR_B0_G1','J3:J171');
          xlswrite(wirtePath,[BI(:,2)],'GTWR_B1_G1','J3:J171');
          xlswrite(wirtePath,[BI(:,3)],'GTWR_B2_G1','J3:J171');
          xlswrite(wirtePath,outputStat','GTWR_S_G1','K2:K7');          
  end
end
end