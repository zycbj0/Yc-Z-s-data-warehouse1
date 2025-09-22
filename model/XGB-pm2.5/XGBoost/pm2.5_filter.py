# -*- coding: utf-8 -*-
import time
from sklearn.model_selection import RandomizedSearchCV, train_test_split
from xgboost import XGBClassifier
from sklearn.datasets import load_wine
from sklearn.metrics import r2_score, mean_squared_error, mean_absolute_error
import pandas as pd
from xgboost import XGBRegressor
import math


# # 加载数据集
# wine = load_wine()
# X = wine.data
# y = wine.target


## 加载数据集
data = pd.read_excel(r'E:\学习\文件一\训练集\12.xlsx')
# test = pd.read_excel(r'E:\学习\文件一\测试集\1.xlsx')

data = data.dropna(axis=0, how='any')
tmp = data.columns.tolist()
# test.columns = tmp
data = data[data['pm25'].notnull()]
data.columns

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
features=['pm10','dewp','co','vsb','temp','dir','spd','no2','so2','slp','o3']  # 12月
# features=['vsb','pm10','co','dewp','temp','no2','o3','so2','spd']  # 春季
# features=['vsb','pm10','co','temp','dewp','o3']  # 夏季
# features=['pm10','temp','co','so2','no2','o3','slp','dir']  # 秋季
# features=['pm10','dewp','o3','co','temp','so2','spd','vsb']  # 冬季

X=data[features]
y = data['pm25']

# 划分训练集和测试集
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.25, random_state=24)

print("---------------------参数寻优----------------------------")
t1 = time.time()

# 定义参数分布
param_dist = {
    'n_estimators': [300, 400, 500, 600, 700, 800, 900, 1000],
    'learning_rate': [0.01, 0.05, 0.1, 0.2, 0.3],
    'max_depth': [3, 4, 5, 6, 7, 8, 9, 10],
    'min_child_weight': [2, 3, 4, 5, 6, 7],
    'subsample': [0.7, 0.8, 0.9],
    'colsample_bytree': [0.7, 0.8, 0.9],
}

# 初始化XGBoost
model = XGBRegressor(random_state=24)

# 初始化随机搜索对象
random_search = RandomizedSearchCV(estimator=model, param_distributions=param_dist, n_iter=3456,cv=5,random_state=24,
                                   scoring='neg_mean_squared_error', verbose=2)

# 执行随机搜索
random_search.fit(X_train, y_train)
t2 = time.time()

# 输出最优参数
print("Best parameters:")
print(random_search.best_params_)
print("time:", t2 - t1)

print("---------------------最优模型----------------------------")
# 使用最优参数创建最优模型
best_params = random_search.best_params_
model_best = random_search.best_estimator_

# 训练
model_best.fit(X_train, y_train)
# 预测
y_pred_best = model_best.predict(X_test)

# 输出最优模型下的评估指标
acc_best = r2_score(y_test, y_pred_best)
print("最优参数 R2:", acc_best)

precision_best = mean_squared_error(y_test, y_pred_best)
recall_best = mean_absolute_error(y_test, y_pred_best)


print("RMSE:", math.sqrt(precision_best))
print("MAE:", recall_best)






