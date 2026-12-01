# Loan Default Risk Analysis | Python, SQL & Power BI

## Project Overview

This project focuses on analyzing loan default patterns to understand the factors associated with borrowers failing to repay their loans.

The project follows an end-to-end data analytics workflow, starting with data understanding and cleaning using Python, followed by SQL-based business analysis in PostgreSQL, and finally developing an interactive Power BI dashboard to visualize key metrics and insights.

## Business Objectives

- Analyze overall loan default and non-default rates.
- Identify employment groups with higher default rates.
- Understand default patterns across different loan purposes.
- Examine the relationship between credit scores, income and loan defaults.
- Compare default rates across applicant categories.
- Present meaningful business insights through an interactive dashboard.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data understanding, cleaning and EDA |
| Pandas | Data manipulation and preparation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| PostgreSQL | Database management and SQL analysis |
| Power BI | Interactive dashboard development |

## Project Workflow

### 1. Data Understanding & Cleaning – Python

Used Python and Jupyter Notebook to understand the dataset and prepare it for analysis.

**Activities performed:**
- Loaded and inspected the dataset using Pandas.
- Examined dataset dimensions, column names and data types.
- Checked missing values and duplicate records.
- Validated unique loan identifiers.
- Reviewed numerical distributions and categorical values.
- Performed Exploratory Data Analysis (EDA).
- Created visualizations to understand relationships between variables and loan defaults.
- Exported the cleaned dataset for further analysis.

**Data Quality Results:**

| Check | Result |
|---|---:|
| Total Records | 255,347 |
| Total Columns | 18 |
| Missing Values | 0 |
| Duplicate Records | 0 |
| Unique Loan IDs | 255,347 |

### 2. SQL Analysis – PostgreSQL

Imported the cleaned dataset into PostgreSQL and performed business-oriented analysis using SQL queries.

**Analysis performed:**
- Calculated total, defaulted and non-defaulted loans.
- Calculated overall default rate.
- Analyzed average loan amount and credit score.
- Compared default rates across employment types.
- Analyzed loan defaults by loan purpose.
- Compared default rates across education and marital status.
- Created income and credit score categories using CASE statements.
- Analyzed default patterns based on mortgage status.

**SQL concepts used:**
`SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `COUNT()`, `SUM()`, `AVG()`, `CASE`, `ROUND()` and aggregate filtering.

### 3. Dashboard Development – Power BI

Used the cleaned dataset to develop an interactive Power BI dashboard for analyzing loan performance and default patterns.

The dashboard presents key portfolio metrics and category-level comparisons to make the analysis easier to understand.

## Dashboard Screenshots

The following screenshots showcase both pages of the Power BI dashboard developed as part of this project. They provide a visual representation of the analysis, key performance indicators (KPIs), and insights derived from the loan dataset.

## PAGE 1

![Dashboard Page 1](Screenshots/page1.png)

## PAGE 2

![Dashboard Page 2](Screenshots/page2.png)

Both screenshots are included below to demonstrate the final dashboard design and its analytical capabilities.

## Key Business Insights

The analysis of 255,347 loan records revealed the following findings:

| Business Question | Key Finding |
|---|---|
| What is the overall default rate? | 11.61% |
| Which employment group has the highest default rate? | Unemployed – 13.55% |
| Which loan purpose has the highest default rate? | Business – 12.33% |
| Which education group has the highest default rate? | High School – 12.88% |
| Which marital group has the highest default rate? | Divorced – 12.53% |
| Which credit score group has the highest default rate? | Low – 12.77% |
| Which income group has the highest default rate? | Low Income – 17.16% |

### Additional Findings

- **Income:** Low-income applicants have a 17.16% default rate, compared with 9.10% for high-income applicants.
- **Credit Score:** Default rates decrease from 12.77% in the low credit score group to 10.21% in the high credit score group.
- **Employment:** Unemployed applicants have a higher default rate (13.55%) than full-time applicants (9.46%).
- **Co-signer:** Applicants without a co-signer have a 12.87% default rate, compared with 10.36% for those with a co-signer.

These findings represent observed relationships in the dataset and do not establish causation.

## Key Metrics

| Metric | Value |
|---|---:|
| Total Loans | 255,347 |
| Defaulted Loans | 29,653 |
| Non-Defaulted Loans | 225,694 |
| Default Rate | 11.61% |
| Non-Default Rate | 88.39% |
| Average Loan Amount | 127,578.87 |
| Average Credit Score | 574.26 |

## Project Structure

```text
Loan-Default-Risk-Analysis/
│
├── Dataset/
│   ├── loan_default.csv
│   └── loan_default_cleaned.csv
│
├── Documentation/
│   └── Loan_Default_Risk_Analysis_Project_Documentation_Updated.docx
│
├── PowerBI/
│   └── Loan_default_dashboard.pbix
│
├── Python/
│   └── 01_data_understanding.ipynb
│
├── Screenshots/
│   ├── page 1.png
│   ├── page 2.png
│   └── Ascending Chart with Coins and Arrow.png
│
├── SQL/
│   └── loan_analysis.sql
│
├── venv/
│
├── README.md
│
└── requirements.txt
```

## Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, PostgreSQL and Power BI.

Starting with raw data understanding and cleaning, followed by SQL-based analysis and interactive dashboard development, the project helped identify important patterns associated with loan defaults.

It provided practical experience in data cleaning, exploratory data analysis, SQL querying, business analysis and data visualization.

---

**Tools:** Python | PostgreSQL | Power BI

**Project Domain:** Banking & Financial Analytics


---

**Author:** Sanyuj Rathod

[LinkedIn link: Sanyuj Rathod](https://www.linkedin.com/in/sanyuj-rathod/)

---