
# 🛒 Blinkit Data Analysis Project  

This project analyzes **Blinkit dataset** using **SQL, Python, and Excel** to generate business insights and build an **interactive dashboard**.  

---

## 📌 Objectives  
- Clean and preprocess raw Blinkit data.  
- Perform **Exploratory Data Analysis (EDA)**.  
- Derive **Key Performance Indicators (KPIs)**.  
- Create **visualizations** in Python.  
- Build an **Excel dashboard** with filters and slicers for business insights.  

---

## 📊 Dashboard (Excel)  
Here’s the interactive dashboard created in Excel:  

 <img width="770" height="397" alt="image" src="https://github.com/user-attachments/assets/ccac186d-74e9-4f8a-ac7f-02042cde7b9b" />


Features:  
- Sales by Outlet Size, Location, Type.  
- Fat Content Contribution.  
- KPIs: Total Sales, Average Sales, Number of Items, Ratings.  
- Year-wise establishment performance.  

---

## 🗄️ Dataset  
The dataset contains product and outlet details, sales, ratings, and other attributes.  

**Sample Columns:**  
- `Item_Identifier`  
- `Item_Fat_Content`  
- `Item_Type`  
- `Outlet_Size`  
- `Outlet_Type`  
- `Outlet_Location_Type`  
- `Outlet_Establishment_Year`  
- `Sales`  
- `Rating`  

---

## 🛠️ Data Cleaning  
- Converted inconsistent values (`LF`, `low fat`) → `Low Fat`.  
- Standardized categories (`reg`) → `Regular`.  
- Removed duplicates, handled missing values.  

**SQL Query Example:**  
```sql
UPDATE Blinkit_data
SET Item_Fat_Content = 
  CASE 
    WHEN Item_Fat_Content IN ('LF', 'low fat') THEN 'Low Fat'
    WHEN Item_Fat_Content IN ('reg') THEN 'Regular'
    ELSE Item_Fat_Content
  END;
````

---

## 📈 SQL Analysis

Some key insights using SQL:

* ✅ Total Sales in Millions
* ✅ Average Sales per Product
* ✅ Number of Items per Outlet Establishment Year
* ✅ Sales Percentage by Outlet Size
* ✅ Sales and Ratings by Location and Type

---

## 🐍 Python Analysis

* Libraries used: `pandas`, `matplotlib`, `seaborn`, `numpy`.
* Created bar charts, line plots, and donut charts for insights.
* Compared trends across outlet locations, sizes, and types.

---

## 🚀 How to Run

1. Clone the repo:

   ```bash
   git clone https://github.com/Ashvini8879/Blinkit-Data-Analysis.git
   cd Blinkit-Data-Analysis
   ```
2. Install requirements:

   ```bash
   pip install -r requirements.txt
   ```
3. Run Python analysis:

   ```bash
   jupyter notebook python/Blinkit_Analysis_python.ipynb
   ```
4. Open `Blinkit_Dashboard.xlsx` for the Excel dashboard.

---

## 📌 Key Insights

* Tier 3 outlets generated the **highest sales**.
* "Low Fat" products accounted for a **major share of sales**.
* Supermarket Type1 dominates sales compared to others.
* Sales peaked in certain establishment years, showing business growth.

---

## 📂 Files Included

* `sql/Blinkit_sql.sql` → SQL queries for analysis.
* `python/Blinkit_Analysis_python.ipynb` → Python notebook with visualizations.
* `excel/Blinkit_Dashboard.xlsx` → Excel dashboard.

---

## 🙌 Author

**Ashvini Davale**

* 🎓 MCA Student | Aspiring Python & SQL Developer


```

