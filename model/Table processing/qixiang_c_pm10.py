import pymysql
import xlrd
import pandas as pd
import os
from openpyxl import load_workbook
# 连接数据库
conn = pymysql.connect(host='localhost', port=3306, user='root', password='123456789', db='data')
# 创建游标对象
cursor = conn.cursor()
# 定义 SQL 语句
insert_sql = "INSERT INTO d_pm10(fid,sj,val,lng,lat) VALUES (%s, %s, %s,%s,%s)"

originPath = "D:\\学习\\文件一\\污染物处理\\pm10\\ao\\"
dirs = os.listdir(originPath)

# 定义一个函数，用来从文件名中提取数字部分
def get_numeric_part(file_name):
    parts = file_name.split('.')[0].split('_')
    return int(parts[3]) if parts[3].isdigit() else 0
num = 0;
# 文件排序
sorted_files = sorted(dirs, key=get_numeric_part)
for file in sorted_files:
    print("读取>>>>>>>>>>>>>>>",file,">>>>>>>>>>>>>>>>>>>>>")
    num = 1 + num;

    file_path = originPath + file
    # 1.打开 Excel 表格并获取表格名称
    workbook = load_workbook(filename=file_path)
    # 获取sheet页
    sheet = pd.read_excel(file_path, sheet_name=workbook.sheetnames[0])

    # 获取excel表格中的行和列数
    print(sheet.shape[0], sheet.shape[1])
    # 定义数据，遍历拼接sql
    data = []
    for index, row in sheet.iterrows():
        user = []
        user.append(int(row['FID']));
        user.append(num);
        user.append(str(row['RASTERVALU']));
        user.append(str(row['lng']));
        user.append(str(row['lat']));
        data.append(tuple(user))
    # 批量插入数据
    cursor.executemany(insert_sql, data)
    # 提交
    conn.commit()
print("------------处理完成--------------")
# 关闭游标
cursor.close()
# 关闭连接
conn.close()
