import pandas as pd

df = pd.read_csv(r'D:\ecom-project\data\ecom_clean.csv')


corr_discount = df[['discount', 'quantity', 'revenue']].corr()['discount']
print("\nКорреляция скидок:")
print(corr_discount)