#!/usr/bin/env python
# coding: utf-8

# In[1]:


import sklearn.metrics
import xlrd as xlrd
from sklearn.model_selection import train_test_split
from xgboost import XGBRegressor
import pandas as pd
import xgboost
import os
import warnings
import math
from sklearn.model_selection import cross_validate
warnings.filterwarnings('ignore')


# In[2]:


data = pd.read_excel(r'E:\学习\文件一\训练集\winter.xlsx')
# data = pd.read_excel(r'E:\学习\文件一\输出结果\训练集系\year.xlsx')
# test = pd.read_excel(r'E:\学习\文件一\输出结果\训练集系\year.xlsx')
# test = pd.read_excel(r'E:\学习\文件一\测试集\1.xlsx')
# test = pd.read_excel(r'E:\学习\文件一\过程\残差输入\summer.xlsx')


# In[3]:


#train和test的列名不一致，调整为一致
tmp = data.columns.tolist()
#del tmp[1]   #date那一列test没有，删掉
# test.columns = tmp


# In[4]:


#train里面有些pm25标签没有值，无法训练，删掉
data = data[data['pm25'].notnull()]


data.columns


# features = data.columns.tolist()[3:15] #+ data.columns.tolist()[0:1]  #将第三列到第17列作为特征入模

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


# In[8]:


#如有空值，补中位数
for i in features:
    tmp = data[i].isnull().sum()
    if tmp > 0:
        tmp_med = data[i].median()
        data[i].fillna(tmp_med, inplace = True)


# In[9]:


model = XGBRegressor(
    learning_rate = 0.05,
    n_estimators = 1000,
    max_depth = 6,
    min_child_weight = 6,
    subsample = 0.8,
    colsample_bytree = 0.8,
    seed = 0
)



# In[10]:


#分割训练测试
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size = 0.25, random_state = 24)

model.fit( X_train, y_train, eval_metric='rmse',
    eval_set=[(X_train, y_train), (X_test, y_test)],
    early_stopping_rounds=20 ,verbose = 100)


# In[11]:


#验证集
X_test['pred'] = model.predict(X_test)
X_test['pm25'] = y_test



# 进行十折交叉验证
scoring = ['r2', 'neg_mean_absolute_error', 'neg_mean_squared_error']
cv_results = cross_validate(model, X, y, cv=10, scoring=scoring, return_train_score=True)

# 打印结果
print("R2: ", round(cv_results['test_r2'].mean(),4))
print("MAE: ", round(-cv_results['test_neg_mean_absolute_error'].mean(),4))
print("RMSE: ", round(math.sqrt(-cv_results['test_neg_mean_squared_error'].mean()),4))



##参数结果
# r2 = metrics.r2_score(y_test,X_test['pred'])
# print(round(r2,4))
# mae = metrics.mean_absolute_error(y_test,X_test['pred'])
# print(round(mae,4))
# rmse = metrics.mean_squared_error(y_test,X_test['pred'])
# print(round(rmse,4))


# In[17]:
importances = model.feature_importances_
feature_importance_df = pd.DataFrame(importances, index=features, columns=['importance'])
print(feature_importance_df.sort_values(by='importance', ascending=False))

#test上输出预测结果
# test['pm25'] = model.predict(test[features])


# In[20]:


# 输出test数据集
# test.to_excel('summer.xlsx',header = True,index = False)


# In[ ]:




