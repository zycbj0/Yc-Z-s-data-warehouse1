#!/usr/bin/env python
# coding: utf-8
# In[1]:

import xlrd as xlrd
from sklearn.model_selection import train_test_split
from xgboost import XGBRegressor
import pandas as pd
import os
from sklearn.metrics import r2_score, mean_squared_error, mean_absolute_error
import warnings
import math
from sklearn.model_selection import cross_validate
import geopandas as gpd
import matplotlib.pyplot as plt
import numpy as np
from mgtwr.model import GWR,GTWR, MGTWR ,MGWR,GWRResults,GTWRResults
from mgtwr.sel import SearchGTWRParameter
from mgtwr.sel import SearchGWRParameter
from mgtwr.model import MGTWR
from sklearn.model_selection import cross_val_score
from sklearn.datasets import make_classification

# 读取数据
data = pd.read_excel(r'E:\学习\文件一\训练集\winter.xlsx')

# #train和test的列名不一致，调整为一致
# tmp = data.columns.tolist()
# #del tmp[1]   #date那一列test没有，删掉
# test.columns = tmp

#train里面有些pm25标签没有值，无法训练，删掉
data = data[data['pm25'].notnull()]

# features=['pm10','dewp','o3','co','so2','temp','no2','vsb','aod','dir','spd']  # 1月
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
features=['pm10','dewp','o3','co','temp','so2','spd','vsb']  # 冬季
X = data[features]
y = data['pm25']
coords = data[['lng', 'lat']]
t = data[['date']]


#如有空值，补中位数
for i in features:
    tmp = data[i].isnull().sum()
    if tmp > 0:
        tmp_med = data[i].median()
        data[i].fillna(tmp_med, inplace = True)
# 定义变量
model = XGBRegressor(
    learning_rate = 0.05,
    n_estimators = 1000,
    max_depth = 6,
    min_child_weight = 6,
    subsample = 0.8,
    colsample_bytree = 0.8,
    seed = 0,
    eval_metric='rmse'
)

bw = 3
tau = 0.1
model.set_params(early_stopping_rounds=20)
# 定义十折交叉验证
cv = 10

# 初始化存储每一折的分数
fold_scores_rmse = []
fold_scores_r2 = []
fold_scores_mae = []
fold_scores2_rmse = []
fold_scores2_r2 = []
fold_scores2_mae = []

# 执行十折交叉验证
for i in range(cv):
    # 划分训练集和测试集
    # t_train, t_test = t[:(i * t.shape[0] // cv), : (i + 1) * t.shape[0] // cv], t[(i + 1) * t.shape[0] // cv:]
    # c_train, c_test = coords[:(i * coords.shape[0] // cv), : (i + 1) * coords.shape[0] // cv], coords[(i + 1) * coords.shape[0] // cv:]
    # X_train, X_test = X[:(i * X.shape[0] // cv), : (i + 1) * X.shape[0] // cv], X[(i + 1) * X.shape[0] // cv:]
    # y_train, y_test = y[:(i * y.shape[0] // cv), : (i + 1) * y.shape[0] // cv], y[(i + 1) * y.shape[0] // cv:]
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=1 / cv, random_state=42 + i, shuffle=True)
    t_train, t_test = train_test_split(t, test_size=1 / cv, random_state=42 + i, shuffle=True)
    c_train, c_test =train_test_split(coords, test_size=1 / cv, random_state=42 + i, shuffle=True)

    # 训练模型
    model.fit(X_train, y_train, eval_set=[(X_train, y_train), (X_test, y_test)], verbose=100)

    # 在测试集上进行预测
    y_pred = model.predict(X_test)

    # 收集预测结果
    y_test = np.array(y_test)
    cancha=y_test-y_pred



    # GWR
    # 创建GWR模型实例并拟合模型
    gwr = GWR(c_test, X_test, cancha, bw, kernel='bisquare', fixed=True)
    gwr_result = gwr.fit()  # 拟合模型并获取结果对象

    # 获取预测值
    a = gwr_result.predict_value
    y1_pred = np.array(a).flatten()
    y1=y_pred+y1_pred


    # GTWR
    gtwr = GTWR(c_test, t_test, X_test, cancha, bw, tau, kernel='bisquare', fixed=True)
    gtwr_result = gtwr.fit()

    # 获取预测值
    c = gtwr_result.predict_value
    y2_pred = np.array(c).flatten()
    y2=y_pred+y2_pred


    # 计算评价参数
    score5=r2_score(y_test, y1)
    print(f"Fold {i + 1} R2: {score5}")
    fold_scores_r2.append(score5)

    score6=r2_score(y_test, y2)
    print(f"Fold {i + 1} R2: {score6}")
    fold_scores2_r2.append(score6)

    score1 = np.sqrt(((y_test - y1) ** 2).mean())
    print(f"Fold {i + 1} RMSE: {score1}")
    fold_scores_rmse.append(score1)

    score2 = np.sqrt(((y_test - y2) ** 2).mean())
    print(f"Fold {i + 1} RMSE: {score2}")
    fold_scores2_rmse.append(score2)

    score3 = abs(y_test - y1).mean()
    print(f"Fold {i + 1} MAE: {score3}")
    fold_scores_mae.append(score3)

    score4 = abs(y_test - y2).mean()
    print(f"Fold {i + 1} MAE: {score4}")
    fold_scores2_mae.append(score4)


# 计算平均分数
r2_1 = np.mean(fold_scores_r2)
r2_2 = np.mean(fold_scores2_r2)
rmse_1 = np.mean(fold_scores_rmse)
rmse_2 = np.mean(fold_scores2_rmse)
mae_1 = np.mean(fold_scores_mae)
mae_2 = np.mean(fold_scores2_mae)

print(f"\nr2_1: \n{r2_1:.4f}")
print(f"rmse_1: \n{rmse_1:.4f}")
print(f"mae_1: \n{mae_1:.4f}\n")
print(f"r2_2: \n{r2_2:.4f}")
print(f"rmse_2: \n{rmse_2:.4f}")
print(f"mae_2: \n{mae_2:.4f}")







