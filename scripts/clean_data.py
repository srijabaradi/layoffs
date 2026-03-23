import pandas as pd

df = pd.read_csv('data/layoffs.csv')
df.columns = df.columns.str.lower().str.strip().str.replace(' ', '_')
df.drop_duplicates(inplace=True)
df['laid_off'] = df['laid_off'].fillna(0)
df['date_layoffs'] = pd.to_datetime(df['date_layoffs'], errors='coerce')
df = df.dropna(subset=['date_layoffs'])
df['year'] = df['date_layoffs'].dt.year
df['month'] = df['date_layoffs'].dt.month
df['month_name'] = df['date_layoffs'].dt.strftime('%B')
for col in ['company', 'country', 'industry']:
    if col in df.columns:
        df[col] = df[col].astype(str).str.strip()
df = df[df['laid_off'] > 0]
df.to_csv('data/cleaned_layoffs.csv', index=False)
print("Cleaned data ready!")
