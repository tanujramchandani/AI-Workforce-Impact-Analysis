# 🤖 AI Workforce Impact Analysis

> **Investigating whether recent workforce reductions are primarily driven by AI adoption or by broader economic, financial, and organizational factors.**

[![Power BI Dashboard](https://img.shields.io/badge/Power%20BI-Live%20Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://app.powerbi.com/links/acqj2ntZeg?ctid=b8e882bd-adbf-41fe-8f82-800914bde7bc&pbi_source=linkShare)
[![GitHub](https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github)](https://github.com/tanujramchandani/AI-Workforce-Impact-Analysis)

---

## 📌 Project Overview

Artificial Intelligence is transforming industries worldwide, reshaping workforce requirements, business operations, and employment patterns. This project analyzes **global layoff trends**, **labor market indicators**, **funding-stage dynamics**, and **AI-related workforce disruption** using data analytics, SQL, and Power BI.

---

## ❓ Problem Statement

As organizations adopt AI technologies and face changing economic conditions, workforce restructuring has become increasingly common.

This project explores:

- 📉 Global layoff trends from **2020–2026**
- 🤖 AI vs Non-AI company workforce patterns
- 🏭 Industry-level layoff concentration
- 💰 Startup and funding-stage impacts
- 📊 Relationship between layoffs and unemployment
- 🌍 Geographic distribution of workforce reductions
- 💪 Labor market resilience during large-scale layoffs

---

## 📂 Datasets Used

### Raw Datasets
| Dataset | Description |
|---|---|
| Global Labor Indicators | Macro-level employment data across countries |
| US Labor Indicators | US-specific unemployment and jobs data |
| Global Layoff Events | Company-level layoff records worldwide |
| News Sentiment Dataset | Sentiment scoring of layoff-related news |

### Processed Datasets
- `global_labor_clean.xlsx`
- `us_labor_clean.xlsx`
- `layoff_events_clean.xlsx`

---

## 🛠️ Tech Stack

| Category | Tools |
|---|---|
| **Data Analysis** | Python, Pandas, NumPy |
| **Visualization** | Power BI, Matplotlib |
| **Database & Querying** | SQL |
| **Development Environment** | Jupyter Notebook |

---

## 🔄 Project Workflow

```
Data Collection → Data Cleaning → EDA → SQL Analysis → Dashboard Development
```

### 1. 📥 Data Collection
Collected and integrated datasets related to global layoffs, labor market indicators, employment statistics, AI company classification, and news sentiment.

### 2. 🧹 Data Cleaning & Preparation
- Missing value treatment
- Duplicate removal
- Data standardization
- Feature engineering
- Data validation

### 3. 🔍 Exploratory Data Analysis (EDA)
Analyzed country-wise, industry-wise, and funding-stage layoffs, along with AI vs Non-AI company comparisons and monthly layoff patterns.

### 4. 🗄️ SQL Analysis
Generated business insights on company-level layoffs, industry rankings, funding-stage behavior, and workforce disruption indicators.

### 5. 📊 Dashboard Development
Built an interactive **Power BI dashboard** with three core views:
- Global Layoff Overview
- Industry & Company Deep Dive
- US Labor Market Analysis

---

## 📊 Dashboard

> 🔗 [**View Live Power BI Dashboard**](https://app.powerbi.com/links/acqj2ntZeg?ctid=b8e882bd-adbf-41fe-8f82-800914bde7bc&pbi_source=linkShare)

### Global Layoffs Overview
![Global Dashboard](images/global_dashboard.png)

### Industry & Company Deep Dive
![Industry Dashboard](images/industry_dashboard.png)

### US Labor Market Analysis
![US Dashboard](images/us_dashboard.png)

**Dashboard Features include:**
- Total Layoffs, Events, Median & Average Layoff Size
- Country-wise Layoff Distribution & Monthly Trends
- AI vs Non-AI Comparison
- Top Companies & Industries by Layoffs
- Funding Stage Analysis
- Monthly Layoffs vs Unemployment Rate
- Rolling 3-Month Average Layoffs

---

## 🔑 Key Findings

### 1. 📐 Layoff Distribution is Highly Skewed
The typical layoff event involved ~**90 employees**, while the average exceeded **340 employees**. A small number of large corporations (Amazon, Meta, Microsoft, Oracle, Intel) disproportionately skewed overall numbers.

### 2. 📅 Most Layoffs Occurred in Q1 and Q2
Layoff announcements were concentrated in the first two quarters — aligned with annual budget reviews, restructuring cycles, and post-holiday financial planning.

### 3. 🌊 Two Major Layoff Waves
| Wave | Period | Driver |
|---|---|---|
| Wave 1 | Mar–May 2020 | COVID-19 pandemic shock |
| Wave 2 | Nov 2022–Jan 2023 | Post-pandemic tech correction |

January 2023 alone recorded ~**60,000 layoffs** — one of the highest months in the dataset.

### 4. 🏭 Industry Concentration
Consumer, Retail, Finance, Hardware, and Technology sectors led in layoffs. Notably, **AI-focused companies accounted for only ~14% of total layoff events**, suggesting most reductions came from traditional organizations — not AI disruption.

### 5. 💸 Funding Stage Matters
| Stage | Layoff Type | Primary Driver |
|---|---|---|
| Seed / Early-Stage | Highest % workforce cut | Cash runway & survival |
| Post-IPO / Public | Highest volume of events | Profitability & investor pressure |

### 6. 🇺🇸 US Dominates Global Layoff Activity
| Country | Share of Layoff Events |
|---|---|
| United States | ~62% |
| India | ~8% |
| Canada | ~4% |
| United Kingdom | ~4% |

### 7. 📈 Tech Layoffs ≠ National Employment Crisis
Despite multiple large waves, US unemployment remained between **3.5%–4.5%**, indicating sector-specific restructuring rather than an economy-wide collapse.

### 8. 📰 News Sentiment = Context, Not Predictor
Sentiment data was concentrated in early 2026 and showed layoff coverage remained high regardless of actual layoff volume — useful for context but unreliable as a predictor.

### 9. ❌ No Strong Link Between Layoffs and National Unemployment
Technology layoffs track a narrow slice of the total workforce; national unemployment statistics absorb these without major shifts.

---

## ✅ Final Conclusion

> **Recent workforce reductions cannot be attributed solely to Artificial Intelligence.**

Layoffs are primarily driven by a combination of:
- Post-pandemic market corrections
- Funding availability constraints
- Investor and shareholder expectations
- Corporate profitability goals
- Industry-specific restructuring

While AI is reshaping workforce requirements, **current layoff trends are driven more by economic and business realities than by direct AI replacement.**

---

## 📁 Repository Structure

```
AI-Workforce-Impact-Analysis/
│
├── data/
│   ├── raw/                          # Original source datasets
│   └── processed/                    # Cleaned datasets (.xlsx)
│
├── notebooks/
│   └── EDA.ipynb                     # Exploratory Data Analysis
│
├── sql/
│   └── AI_Disruption_Index_Analysis.sql   # SQL business insights
│
├── dashboard/
│   └── AI_IMPACT_ANALYSIS.pbix       # Power BI dashboard file
│
├── images/                           # Dashboard screenshots
│
├── README.md
├── requirements.txt
└── .gitignore
```

---

## 🚀 Future Improvements

- [ ] Predictive layoff forecasting using Machine Learning
- [ ] Real-time labor market data integration
- [ ] Industry-level AI adoption scoring
- [ ] Streamlit deployment for interactive web access
- [ ] Automated data refresh pipeline

---

## 👤 Author

**Tanuj Ramchandani**  
B.E. Information Technology — UIET Chandigarh, Panjab University

[![GitHub](https://img.shields.io/badge/GitHub-tanujramchandani-181717?style=flat-square&logo=github)](https://github.com/tanujramchandani/AI-Workforce-Impact-Analysis)
[![Power BI](https://img.shields.io/badge/Power%20BI-Live%20Dashboard-F2C811?style=flat-square&logo=powerbi&logoColor=black)](https://app.powerbi.com/links/acqj2ntZeg?ctid=b8e882bd-adbf-41fe-8f82-800914bde7bc&pbi_source=linkShare)

---

*⭐ If you found this project useful, consider starring the repository!*
