% Æô¶¯³ÌÐò
clc;
clear;

path = 'D:\MATLAB\FeatureSelectionForGTWR\Data\';
fileName = 'CHJZXY_GTWR.xls'; 
TrainDataNorm = ReadGTWRData( path,fileName);
band =200000;
miu =5;
 AForwardOutput = ForwardForGTWR( TrainDataNorm,'gauss',10000000,1 );
 ABackStepOutput = BackStepForGTWR( TrainDataNorm, 'gauss',100000,5);
AStepwiseOutput = StepwiseForGTWR( TrainDataNorm, 'gauss',200000,5 );
   
nRows=size(TrainDataNorm.X,1);
ForwardDataNorm.X= AForwardOutput.SX;
ForwardDataNorm.XOne = [ones(nRows,1),AForwardOutput.SX];
ForwardDataNorm.Y =TrainDataNorm.Y;
ForwardDataNorm.u =TrainDataNorm.u;
ForwardDataNorm.v =TrainDataNorm.v;
ForwardDataNorm.t =TrainDataNorm.t;

BackDataNorm.X= ABackStepOutput.SX;
BackDataNorm.XOne = [ones(nRows,1),ABackStepOutput.SX];
BackDataNorm.Y =TrainDataNorm.Y;
BackDataNorm.u =TrainDataNorm.u;
BackDataNorm.v =TrainDataNorm.v;
BackDataNorm.t =TrainDataNorm.t;

StpDataNorm.X= AStepwiseOutput.Seletions;
StpDataNorm.XOne = [ones(nRows,1),AStepwiseOutput.Seletions];
StpDataNorm.Y =TrainDataNorm.Y;
StpDataNorm.u =TrainDataNorm.u;
StpDataNorm.v =TrainDataNorm.v;
StpDataNorm.t =TrainDataNorm.t;

[FPredictY,FBI,FPvalue,FAIC,FSigma] = GTWRFixedStat( ForwardDataNorm,'gauss',100000,5);
 ZFStat = BaseStat(3,TrainDataNorm.Y,FPredictY);
 [BPredictY,BBI,BPvalue,BAIC,BSigma] = GTWRFixedStat( BackDataNorm,'gauss',120000,5);
ZBStat = BaseStat(3,TrainDataNorm.Y,BPredictY);
  [SPredictY,SBI,SPvalue,SAIC,SSigma] = GTWRFixedStat( StpDataNorm,'gauss',95000,5);
 ZSStat = BaseStat(3,TrainDataNorm.Y,SPredictY);
 