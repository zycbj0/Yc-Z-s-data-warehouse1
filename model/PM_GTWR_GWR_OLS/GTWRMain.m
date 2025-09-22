clc;
clear;
path = 'D:\MATLAB\MGTWR\MGTWRData\data\';
fileName1 = 'data1_500.xls'; 
TrainDataNorm1  = ReadGTWRData( path,fileName1,'yes');
Bandwidth =5;
Miu =2;
for i =1:size(Miu,2)
    for j = 1:size(Bandwidth,2)
        [PredictY,BI1,Pvalue,AIC(i,j),Sigma] = GTWRFixedStat( TrainDataNorm1,'gauss',Bandwidth(j),Miu(i));     
        BIMean1(i+j-1,1)=mean(BI1(:,1));
        BIMean1(i+j-1,2)=mean(BI1(:,2));
        BIMean1(i+j-1,3)=mean(BI1(:,3));
    end
end
minAIC1 = min(min(AIC));
[a1,b1]=find(AIC==minAIC1);
band1 = Bandwidth(b1);
m1=Miu(a1);
[PredictY1,BI1,Pvalue1,AIC1,Sigma1] = GTWRFixedStat( TrainDataNorm1,'gauss',band1,m1);
Stat1 = BaseStat(3,TrainDataNorm1.Y,PredictY1);

% 

fileName2 = 'data2_500.xls'; 
TrainDataNorm2  = ReadGTWRData( path,fileName2,'yes');
Bandwidth =10;
Miu =2;
for i =1:size(Miu,2)
    for j = 1:size(Bandwidth,2)
        [PredictY,BI2,Pvalue,AIC(i,j),Sigma] = GTWRFixedStat( TrainDataNorm2,'gauss',Bandwidth(j),Miu(i));
        BIMean2(i+j-1,1)=mean(BI2(:,1));
        BIMean2(i+j-1,2)=mean(BI2(:,2));
        BIMean2(i+j-1,3)=mean(BI2(:,3));
    end
end
minAIC2 = min(min(AIC))
[a2,b2]=find(AIC==minAIC2);
band2 = Bandwidth(b2);
m2=Miu(a2);
[PredictY2,BI2,Pvalue2,AIC2,Sigma2] = GTWRFixedStat( TrainDataNorm2,'gauss',band2,m2);
Stat2 = BaseStat(4,TrainDataNorm2.Y,PredictY2);


fileName3 = 'data3_500.xls'; 
TrainDataNorm3  = ReadGTWRData( path,fileName3,'yes');
Bandwidth =15;
Miu =2;
for i =1:size(Miu,2)
    for j = 1:size(Bandwidth,2)
        [PredictY,BI3,Pvalue,AIC(i,j),Sigma] = GTWRFixedStat( TrainDataNorm3,'gauss',Bandwidth(j),Miu(i));
        BIMean3(i+j-1,1)=mean(BI3(:,1));
        BIMean3(i+j-1,2)=mean(BI3(:,2));
        BIMean3(i+j-1,3)=mean(BI3(:,3));
    end
end
minAIC3 = min(min(AIC))
[a3,b3]=find(AIC==minAIC3);
band3 = Bandwidth(b3);
m3=Miu(a3);
[PredictY3,BI3,Pvalue3,AIC3,Sigma3] = GTWRFixedStat( TrainDataNorm3,'gauss',band3,m3);
Stat3= BaseStat(5,TrainDataNorm3.Y,PredictY3);
R2=[Stat1.R2,Stat2.R2,Stat3.R2]