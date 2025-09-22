
import pandas as pd
import geopandas as gpd
import matplotlib.pyplot as plt
import numpy as np
from mgtwr.model import GWR,GTWR, MGTWR ,MGWR,GWRResults,GTWRResults
from mgtwr.sel import SearchGTWRParameter
from mgtwr.sel import SearchGWRParameter
from mgtwr.model import MGTWR
import math


# 读取数据
data = pd.read_excel(r'E:\学习\文件一\训练集\1.xlsx')
# test = pd.read_excel(r'E:\学习\文件一\测试集\1.xlsx')
# data = pd.read_excel(r'E:\学习\文件一\输出结果\训练集系\1.xlsx')
# test = pd.read_excel(r'E:\学习\文件一\输出结果\测试集系\1.xlsx')

features=['pm10','dewp','o3','co','so2','temp','no2','vsb','aod','dir','spd']  # 1月
# features=['pm10','co','so2','vsb','dir','no2','o3','temp','spd']  # 2月
# features=['vsb','pm10','temp','co','so2','spd','dewp','slp','aod']  # 3月
# features=['vsb','co','pm10','so2','no2','o3','temp','dir','dewp','slp','spd']  # 4月
# features=['co','pm10','vsb','temp','so2','no2','o3','dewp','spd','slp','aod','dir']  # 5月
# features=['co','pm10','vsb','so2','temp','slp','o3','dir','dewp','aod','spd','no2']  # 6月
# features=['vsb','pm10','co','o3','no2','temp','so2']  # 7月
# features=['pm10','vsb','co','so2','dir','no2','o3']  # 8月
# features=['pm10','vsb','co','so2','dewp','no2']  # 9月
# features=['pm10','dewp','co','o3','so2','no2','spd','vsb','slp','dir','temp','aod']  # 10月
# features=['pm10','vsb','co','so2','no2','o3','temp','dewp','aod','slp','dir']  # 11月
# features=['pm10','dewp','co','vsb','temp','dir','spd','no2','so2','slp','o3']  # 12月
# features=['vsb','pm10','co','dewp','temp','no2','o3','so2','spd']  # 春季
# features=['vsb','pm10','co','temp','dewp','o3']  # 夏季
# features=['pm10','temp','co','so2','no2','o3','slp','dir']  # 秋季
# features=['pm10','dewp','o3','co','temp','so2','spd','vsb']  # 冬季

# 定义变量
coords = data[['lng','lat']]
t = data[['date']]
X = data[features] # 自变量
y = data[['pm25']]  # 因变量
# y = data[['cancha']]

# 搜索模型的最佳参数  gaussian  bisquare   exponential
se = SearchGWRParameter(coords, X, y, kernel='gaussian', fixed=True)
bw=se.search(criterion = 'AICc',bw_min=1.7,bw_max=6.2,verbose=True, time_cost=True)
sel = SearchGTWRParameter(coords, t, X, y, kernel='gaussian', fixed=True)
bw,tau= sel.search(criterion = 'AICc',bw_min=bw-0.1,bw_max=bw+0.1,tau_min=0.1,tau_max=3.0,verbose=True, time_cost=True)
# bw=1.7
# tau=0.4

# GWR
# 创建GWR模型实例并拟合模型
gwr = GWR(coords, X, y, bw, kernel='bisquare', fixed=True)
gwr_result = gwr.fit()  # 拟合模型并获取结果对象

# 获取预测值
y_pred = gwr_result.predict_value

# 输出模型的判定系数 R2
print("R2: ", round(gwr_result.R2,4))

# 计算RMSE
rmse = np.sqrt(((y_pred - y) ** 2).mean())
print("RMSE: ", round(rmse,4))

# 计算MAE
mae = abs(y_pred - y).mean()
print("MAE: ", round(mae,4))

# 获取AIC
AIC = gwr_result.aic
print("AIC: ", AIC)

print("带宽：",gwr_result.bw)

# # 预测
# test['pm25']=gwr_result.predict_value
#
# # 输出
# test.to_excel('1_gwr.xlsx',header = True,index = False)



# GTWR
# 创建GTWR模型实例并拟合模型
gtwr = GTWR(coords, t, X, y, bw, tau, kernel='bisquare', fixed=True)
gtwr_result=gtwr.fit()

# 获取预测值
y_pred = gtwr_result.predict_value

# 输出模型的判定系数 R2
print("R2: ", round(gtwr_result.R2,4))

# 计算RMSE
rmse = np.sqrt(((y_pred - y) ** 2).mean())
print("RMSE: ", round(rmse,4))

# 计算MAE
mae = abs(y_pred - y).mean()
print("MAE: ", round(mae,4))

# 获取AIC
AIC = gtwr_result.aic
print("AIC: ", AIC)

print("带宽：",gtwr_result.bw)
print("时间因子：",gtwr_result.tau)

# # 预测
# test['pm25']=gtwr_result.predict()
#
# # 输出
# test.to_excel('1_gtwr.xlsx',header = True,index = False)
































