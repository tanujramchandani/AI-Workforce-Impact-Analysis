/* ============================================================
   AI DISRUPTION INDEX — SQL ANALYSIS
   Database   : ai_impact_db
   Dialect    : MySQL
   Tables     : layoff_events, global_labor, us_labor
   Author     : Tanuj Ramchandani

   Structure:
     Section 1 — Core Metrics
     Section 2 — Trend & Comparative Analysis
     Section 3 — Window Functions & Macro Signals
   ============================================================ */

USE ai_impact_db;


/* ============================================================
   SECTION 1 — CORE METRICS
   ============================================================ */

-- 1.1 Total layoffs by country, ranked descending
-- Validates: ~62% of global layoffs concentrated in the US
SELECT
    country,
    COUNT(*) AS total_layoff_events,
    SUM(layoff_count) AS total_layoff_count
FROM layoff_events
GROUP BY country
ORDER BY total_layoff_count DESC;


-- 1.2 Top 10 companies by total layoffs
-- Shows the biggest single contributors (Oracle, Netflix, etc.)
SELECT
    company,
    country,
    SUM(layoff_count) AS total_layoff_count
FROM layoff_events
GROUP BY company, country
ORDER BY total_layoff_count DESC
LIMIT 10;


-- 1.3 Layoffs by industry
-- Reproduces the Finance / Retail / Healthcare ranking from EDA
SELECT
    industry,
    SUM(layoff_count) AS total_layoffs
FROM layoff_events
GROUP BY industry
ORDER BY total_layoffs DESC;


-- 1.4 Complete shutdowns only (100% of workforce laid off)
-- Business context: isolates companies that fully collapsed, not just downsized
SELECT
    company,
    layoff_count,
    pct_workforce
FROM layoff_events
WHERE pct_workforce = 100
ORDER BY layoff_count DESC;


/* ============================================================
   SECTION 2 — TREND & COMPARATIVE ANALYSIS
   ============================================================ */

-- 2.1 Monthly layoff trend
-- Reproduces the time-series pattern (spikes vs. dips) seen in EDA
SELECT
    DATE_FORMAT(date, '%Y-%m') AS month,
    SUM(layoff_count) AS total_layoffs
FROM layoff_events
GROUP BY DATE_FORMAT(date, '%Y-%m')
ORDER BY month;


-- 2.2 Average layoffs and avg. % of workforce affected, by funding stage
-- Note: MySQL has no native MEDIAN() — AVG used here;
-- median analysis was done separately in Python EDA to validate the U-shaped risk pattern
SELECT
    stage,
    ROUND(AVG(layoff_count), 0) AS average_layoffs,
    ROUND(AVG(pct_workforce), 2) AS average_percentage
FROM layoff_events
GROUP BY stage
ORDER BY average_layoffs DESC;


-- 2.3 AI vs. non-AI companies — layoff comparison
-- Validates the mean vs. median divergence finding (AI companies skew higher on avg.)
SELECT
    is_ai_company,
    COUNT(*) AS no_of_companies,
    ROUND(AVG(layoff_count), 0) AS avg_layoffs,
    ROUND(AVG(pct_workforce), 2) AS avg_layoff_percentage,
    ROUND(AVG(raised_mm), 2) AS average_raised_money
FROM layoff_events
GROUP BY is_ai_company
ORDER BY no_of_companies DESC;


-- 2.4 Year-over-year layoff growth rate per country (LAG window function)
WITH yearly AS (
    SELECT
        country,
        YEAR(date) AS year,
        SUM(layoff_count) AS total_layoffs
    FROM layoff_events
    GROUP BY country, YEAR(date)
)
SELECT
    country,
    year,
    total_layoffs,
    LAG(total_layoffs) OVER (PARTITION BY country ORDER BY year) AS prev_layoffs,
    ROUND(
        (total_layoffs - LAG(total_layoffs) OVER (PARTITION BY country ORDER BY year))
        * 100 / LAG(total_layoffs) OVER (PARTITION BY country ORDER BY year)
    , 2) AS year_over_year_trend
FROM yearly
ORDER BY country, year;


-- 2.5 Industries with the highest avg. % of workforce laid off
-- Filtered to industries with 20+ events to remove small-sample noise
SELECT
    industry,
    COUNT(*) AS total_events,
    ROUND(AVG(pct_workforce), 1) AS avg_pct_workforce,
    ROUND(AVG(layoff_count), 0) AS avg_layoff_count
FROM layoff_events
GROUP BY industry
HAVING COUNT(*) >= 20
ORDER BY avg_pct_workforce DESC;


/* ============================================================
   SECTION 3 — WINDOW FUNCTIONS & MACRO SIGNALS
   ============================================================ */

-- 3.1 Rolling 3-month average of layoffs
-- Smooths the spike-and-dip pattern observed in the monthly trend
WITH monthly AS (
    SELECT
        DATE_FORMAT(date, '%Y-%m') AS month,
        SUM(layoff_count) AS total_layoffs
    FROM layoff_events
    GROUP BY DATE_FORMAT(date, '%Y-%m')
)
SELECT
    month,
    total_layoffs,
    ROUND(AVG(total_layoffs) OVER (
        ORDER BY month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) AS rolling_avg
FROM monthly
ORDER BY month;


-- 3.2 Dominant company per industry (DENSE_RANK)
-- Finds the single biggest layoff contributor within each industry
WITH industry_company AS (
    SELECT
        industry,
        company,
        SUM(layoff_count) AS total_layoffs
    FROM layoff_events
    GROUP BY industry, company
),
ranked AS (
    SELECT
        *,
        DENSE_RANK() OVER (PARTITION BY industry ORDER BY total_layoffs DESC) AS rnk
    FROM industry_company
)
SELECT
    industry,
    company,
    total_layoffs
FROM ranked
WHERE rnk = 1
ORDER BY total_layoffs DESC;


-- 3.3 Layoffs vs. unemployment rate — decoupling signal (core insight)
-- Flags months where layoffs spiked but unemployment stayed flat
-- i.e. AI-driven layoffs decoupled from broader macro/economic conditions
WITH cte_layoffs AS (
    SELECT
        DATE_FORMAT(date, '%Y-%m') AS month,
        SUM(layoff_count) AS total_layoffs
    FROM layoff_events
    WHERE country = 'United States'
    GROUP BY DATE_FORMAT(date, '%Y-%m')
),
cte_unemployment AS (
    SELECT
        DATE_FORMAT(date, '%Y-%m') AS month,
        ROUND(AVG(unemployment_rate), 2) AS unemployment_rate
    FROM us_labor
    GROUP BY DATE_FORMAT(date, '%Y-%m')
),
cte_layoffs_lag AS (
    SELECT
        *,
        LAG(total_layoffs) OVER (ORDER BY month) AS prev_month_layoffs
    FROM cte_layoffs
),
cte_unemployment_lag AS (
    SELECT
        *,
        LAG(unemployment_rate) OVER (ORDER BY month) AS prev_month_unemployment
    FROM cte_unemployment
)
SELECT
    a.month,
    a.total_layoffs,
    a.prev_month_layoffs,
    ROUND(a.total_layoffs - a.prev_month_layoffs, 0) AS layoff_mom_change,
    ROUND(b.unemployment_rate, 2) AS unemployment_rate,
    ROUND(b.prev_month_unemployment, 2) AS prev_month_unemployment,
    ROUND(b.unemployment_rate - b.prev_month_unemployment, 2) AS unemployment_mom_change,
    CASE
        WHEN (a.total_layoffs - a.prev_month_layoffs) > 5000
             AND (b.unemployment_rate - b.prev_month_unemployment) < 0.5
            THEN 'SPIKE - Decoupled from macro'
        WHEN (a.total_layoffs - a.prev_month_layoffs) > 5000
             AND (b.unemployment_rate - b.prev_month_unemployment) >= 0.5
            THEN 'SPIKE - Economy wide shock'
        WHEN (a.total_layoffs - a.prev_month_layoffs) < -5000
            THEN 'Recovery'
        ELSE 'Normal'
    END AS layoff_signal
FROM cte_layoffs_lag a
JOIN cte_unemployment_lag b
    ON a.month = b.month
ORDER BY a.month;
