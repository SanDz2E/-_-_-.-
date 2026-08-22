import pandas as pd
import matplotlib.pyplot as plt


df = pd.read_csv(r'D:\ecom-project\data\ecom_clean.csv')

# Корреляции
corr = df[['revenue', 'quantity', 'unit_price']].corr()['revenue']
print("Корреляция выручки:")
print(corr)


# График: scatter plot (выручка от количества)
plt.figure(figsize=(6, 4))
plt.scatter(df['quantity'], df['revenue'], alpha=0.4, s=10, color='#1f77b4')
plt.xlabel('Количество товаров')
plt.ylabel('Выручка')
plt.title('Зависимость выручки от количества товаров')
plt.grid(True, linestyle='--', alpha=0.3)
plt.tight_layout()
plt.show()