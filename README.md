# 🌍 Global Layoffs Analysis

This project analyzes global layoff trends across companies, industries, and countries using real-world data.
It follows a complete pipeline from data cleaning to SQL-based analysis and dashboard visualization.
The objective is to uncover meaningful patterns and insights behind layoffs over time.

---

## ⚙️ Tech Stack

* Python (Pandas)
* MySQL
* Power BI / Tableau

---

## 📊 Dashboard Preview

![Overview](dashboard/first.png)

![Country & Industry](dashboard/second.png)

![Trends](dashboard/third.png)

---

## 📌 Key Insights

* A small number of companies contributed significantly to total layoffs
* Certain industries showed consistently higher impact
* Layoffs showed clear spikes during specific time periods

---

## 🚀 How to Run

1. Run `clean_data.py` to preprocess the dataset
2. Execute `load_to_mysql.sql` to load data into MySQL
3. Run queries from `analysis_queries.sql`
4. View dashboards from the dashboard folder
