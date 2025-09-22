#!/usr/bin/env python
# coding: utf-8

# In[1]:


import sklearn.metrics
import xlrd as xlrd
from sklearn.model_selection import train_test_split
from xgboost import XGBRegressor
import pandas as pd
import os
import warnings
warnings.filterwarnings('ignore')


# In[2]:


data = pd.read_excel(r'E:\学习\文件一\小论文2数据\新数据\处理\C1.xls')
test = pd.read_excel(r'E:\学习\文件一\结果\chuna.xls')


# In[3]:


#train和test的列名不一致，调整为一致
tmp = data.columns.tolist()
#del tmp[1]   #date那一列test没有，删掉
test.columns = tmp


# In[4]:


#train里面有些pm25标签没有值，无法训练，删掉
data = data[data['pm25'].notnull()]


# In[5]:


data.columns


# In[6]:


#xgb


# In[7]:


features = data.columns.tolist()[3:13] #+ data.columns.tolist()[0:1]  #将第三列到第17列作为特征入模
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
    learning_rate = 0.1,
    n_estimators = 1000,
    max_depth = 1,
    min_child_weight = 5,
    subsample = 0.5,
    colsample_bytree = 0.8,
    seed = 0
)
from sklearn import metrics


# In[10]:


#分割训练测试
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size = 0.3, random_state = 1)

model.fit( X_train, y_train, eval_metric='rmse',
    eval_set=[(X_train, y_train), (X_test, y_test)],
    early_stopping_rounds=20 ,verbose = 100)


# In[11]:


#验证集
X_test['pred'] = model.predict(X_test)
X_test['pm25'] = y_test


# In[12]:


r2 = metrics.r2_score(y_test,X_test['pred'])
print(r2)


# In[13]:


mae = metrics.mean_absolute_error(y_test,X_test['pred'])
print(mae)


# In[14]:


rmse = metrics.mean_squared_error(y_test,X_test['pred'])
print(rmse)


# In[17]:


#test上输出预测结果
test['pm25'] = model.predict(test[features])


# In[20]:


#输出test数据集
test.to_csv('2020春.csv',header = True,index = False)


# In[ ]:




