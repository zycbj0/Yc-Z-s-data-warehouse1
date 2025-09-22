clc;
clear;

path ='D:\资料\文献与文档\我的论文\测绘科学投稿\基于贪心算法的地理加权回归特征变量选择\实验材料\AIC.xlsx';
%  data=xlsread(path,'sheet1');
% data2 = xlsread(path,'sheet2');
% y =[data(1,:),data(2,1:10),data(3,1:9),data(4,1:8)];
% x = 1:size(y,2);

data=xlsread(path,'sheet3');
data2 = xlsread(path,'sheet4');
y =[data(1,:),data(2,1:10),data(3,1:9),data(4,1:8),data(5,1:7),data(6,1:6)];
x = 1:size(y,2);


plot(x,y);
ylabel('ACI','Fontsize',11)
xlabel('迭代次数','Fontsize',11)

hold on
plot(data2(1,1),data2(1,2),'r*','MarkerSize',8);
%legend('ACI','保留变量')
legend('ACI','剔除变量')
hold on 
plot(data2(2,1),data2(2,2),'r*', 'MarkerSize',8);
hold on
plot(data2(3,1),data2(3,2),'r*', 'MarkerSize',8);
hold on
plot(data2(4,1),data2(4,2),'r*', 'MarkerSize',8);

hold on
plot(data2(5,1),data2(5,2),'r*', 'MarkerSize',8);
hold on
%plot(data2(6,1),data2(6,2),'r*', 'MarkerSize',8);


hold on 
plot(11,-1500:5:-800);
hold on
plot(21,-1500:5:-800);
hold on 
plot(30,-1500:5:-800);
hold on 
plot(38,-1500:5:-800);
hold on 
plot(45,-1500:5:-800);

axis([0 55 -1400 -900])