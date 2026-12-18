# BrightLearn Business Analytics Case Studies

This repository contains two business analytics projects completed through **BrightLearn Academy**. Each project follows a consistent analytical workflow: understanding the business problem, exploring and preparing the data, analysing performance, identifying insights, and presenting practical recommendations.

## Case Studies

- [Case Study 1: Bright Coffee Shop Sales Analysis](#case-study-1-bright-coffee-shop-sales-analysis)
- [Case Study 2: BrightTV Viewership Analytics](#case-study-2-brighttv-viewership-analytics)

---

# Case Study 1: Bright Coffee Shop Sales Analysis

## 1. Overview

Bright Coffee Shop is a sales analysis project based on transaction-level data covering **January to June 2023**. The analysis was prepared for the business's CEO to understand sales performance, product demand, store performance, and customer purchasing patterns.

The focus is on identifying what drives revenue and where the business can improve sales while protecting product availability and service levels.

## 2. Objective

The objective was to use SQL, data analysis, and visualisation to help the business understand:

- Which product categories and product types generate the most revenue.
- How revenue and units sold change over time.
- Which stores contribute most to sales.
- Which periods of the day have the highest and lowest sales activity.
- What actions could improve product performance and overall revenue.

## 3. Data

**Source:** The BrightLearn-provided Bright Coffee Shop case study brief and the accompanying sales transaction file included in this repository.

**Size:** 149,116 transaction records across the January–June 2023 period. The source dataset contains 11 fields.

**Key fields:**

| Field | Description |
|---|---|
| `transaction_id` | Transaction identifier |
| `transaction_date` | Date of the transaction |
| `transaction_time` | Time of the transaction |
| `transaction_qty` | Number of units purchased |
| `store_id` | Store identifier |
| `store_location` | Store location |
| `product_id` | Product identifier |
| `unit_price` | Price per unit |
| `product_category` | Broad product category |
| `product_type` | Product type |
| `product_detail` | Specific product description |

The original `unit_price` field required numeric conversion because some values used a comma as the decimal separator.

## 4. Summary Statistics

| Measure | Result |
|---|---:|
| Total transactions | 149,116 |
| Total units sold | 214,470 |
| Total revenue | 698.8K |
| Revenue growth, January to June | 103.8% |
| Units sold growth, January to June | 104.8% |
| Revenue per unit, January | 3.28 |
| Revenue per unit, June | 3.27 |

*Revenue is shown in dataset-reported units. The source workbook does not specify the currency.*

**Monthly revenue:**

| Month | Revenue |
|---|---:|
| January | 81.7K |
| February | 76.1K |
| March | 98.8K |
| April | 118.9K |
| May | 156.7K |
| June | 166.5K |

**Store revenue:**

| Store | Revenue |
|---|---:|
| Hell's Kitchen | 236.5K |
| Astoria | 232.2K |
| Lower Manhattan | 230.1K |

**Revenue by time of day:**

| Period | Revenue |
|---|---:|
| Morning | 388.3K |
| Afternoon | 204.7K |
| Evening | 102.9K |
| Night | 2.9K |

## 5. Methodology

1. **Data exploration:** Reviewed the source dataset, field types, record count, duplicate records, and missing values.
2. **Data preparation:** Converted `unit_price` from text to a numeric data type, handling comma decimal separators.
3. **Calculated fields:** Calculated transaction revenue using `transaction_qty × unit_price`.
4. **Date and time analysis:** Extracted month and day information and grouped transactions into time-of-day categories.
5. **Aggregation:** Used SQL to summarise revenue and units sold by month, store, product category, product type, and time of day.
6. **Visual analysis:** Used Excel pivot tables and charts to compare performance and communicate the results in a dashboard and CEO presentation.

## 6. Key Insights

- **Growth was volume-led:** Revenue increased by 103.8% between January and June, while units sold increased by 104.8%. Revenue per unit remained broadly stable, moving from 3.28 to 3.27.
- **Coffee and tea drive the portfolio:** These two categories generated 66.7% of total revenue. The four leading categories together contributed 88.9%.
- **Morning is the strongest trading period:** Morning sales contributed 55.6% of revenue. Morning and afternoon combined contributed 84.9%.
- **Store revenue is balanced:** The difference between the highest and lowest store revenue was only 2.8%. Lower Manhattan sold the most units (71,742) but generated the lowest revenue of the three stores.
- **Coffee beans show premium-value potential:** The category generated 40.1K in revenue from 1,828 units, making it a potential cross-selling opportunity.
- **Night trading contributes little revenue:** Night sales accounted for approximately 0.4% of total revenue.

## 7. Recommendations

1. **Protect the morning peak:** Review morning staffing, stock availability, and preparation levels. Track stockouts, customer wait times, and revenue per labour hour.
2. **Grow average basket value:** Test coffee and tea pairings with bakery items and relevant add-ons. Measure average basket value, add-on rate, and gross margin before scaling promotions.
3. **Build on premium product opportunities:** Test cross-selling coffee beans and other higher-value products while keeping core coffee and tea products available.
4. **Use consistent store scorecards:** Compare product mix, daypart performance, revenue per transaction, labour productivity, and store margin. Avoid reallocating resources based on revenue alone.
5. **Review low-volume trading periods:** Assess staffing and operating costs during the night period before making changes to operating hours.

## 8. Project Files

### Input Files

- [Bright Coffee Shop case study brief (PDF)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Project%20Description%20and%20Raw%20Data/1793556499271_Bright_Coffee_Shop___Case_Study_Description.pdf)
- [Bright Coffee Shop raw sales data (CSV)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Project%20Description%20and%20Raw%20Data/1793556504234_Bright_Coffee_Shop_Sales.csv)

### Working Files

- [SQL data processing and analysis code](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Data%20Processing/Bright%20Coffee%20Shop%20Code.sql)
- [Cleaned sales dataset (Excel)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Data%20Processing/Bright%20Coffee%20Shop%20Cleaned%20Dataset.xlsx)
- [Project planning document (PDF)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Project%20Planning/Project%20Planning.pdf)
- [Project Gantt chart (Excel)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Project%20Planning/Bright%20Coffee%20Shop%20Gantt%20Chart.xlsx)
- [Pivot tables and graphs (Excel)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Project%20Presentation/Bright%20Coffe%20Case%20Pivot%20Tables%20and%20Graphs.xlsx)

### Output Files

- [Sales dashboard (PDF)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Project%20Presentation/Bright%20Coffee%20Shop%20Sales%20Dashboard.pdf)
- [Sales performance analysis presentation (PowerPoint)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/Bright%20Coffee%20Shop%20Case%20Study/Project%20Presentation/Bright%20Coffee%20Shop%20Sales%20Performance%20Analysis%20(3).pptx)

## 9. Tools Used

- **Databricks SQL:** Data exploration, data preparation, calculated fields, and aggregation.
- **Microsoft Excel:** Cleaned data review, pivot tables, charts, and supporting analysis.
- **Miro:** Project planning and process mapping.
- **Microsoft PowerPoint:** Presentation of findings and recommendations.

---

# Case Study 2: BrightTV Viewership Analytics

## 1. Overview

BrightTV is a viewership analytics project focused on understanding how people use a streaming television service and identifying opportunities to improve engagement and grow the subscriber base.

The analysis combines subscriber profile information with viewing-session records. The supplied viewing data covers **1 January to 31 March 2016 in UTC**. Five sessions fall on 1 April after timestamps are converted to South African time, so April is treated as a partial day rather than a full month.

The results describe historical viewing behaviour in the supplied extract. They should not be treated as a forecast of current subscriber behaviour.

## 2. Objective

The objective was to provide the BrightTV CEO with evidence-based insights to support customer value management and subscriber growth by:

- Understanding subscriber and viewing-session activity.
- Identifying viewing trends by channel, day, month, and time of day.
- Exploring how viewing consumption varies across available demographic groups.
- Identifying low-consumption days and opportunities for targeted content recommendations.
- Recommending initiatives that could improve repeat viewing, engagement, and subscriber acquisition.

## 3. Data

**Source:** The BrightLearn-provided BrightTV case study brief and two supplied datasets: User Profiles and Viewership.

**Size:**

| Dataset | Source records |
|---|---:|
| User Profiles | 5,375 |
| Viewership | 10,000 |
| Total source records | 15,375 |

The viewership extract contains 10,000 recorded sessions. Five exact duplicate row copies were consolidated, leaving 9,995 distinct output rows; the session multiplicities were retained for session-based calculations.

**Key fields:**

| Dataset | Key fields |
|---|---|
| User Profiles | `UserID`, `Gender`, `Race`, `Age`, `Province`, `Name`, `Surname`, `Email`, `Social Media Handle` |
| Viewership | `UserID0`, `userid4`, `Channel2`, `RecordDate2`, `Duration 2` |

**Data quality considerations:**

- The two viewing identifier fields differ in 485 records. The profile join uses `UserID0`, so unique-viewer and demographic results should be treated as provisional until the identity key is confirmed.
- Age is recorded as 0 for 260 sessions and is treated as Unknown rather than as an under-18 age.
- Race is missing for 1,067 sessions (10.7%); gender is missing for 262 sessions (2.6%); and province is missing for 263 sessions (2.6%).
- Viewing timestamps were supplied in UTC and converted to the `Africa/Johannesburg` time zone for local-day and time-of-day analysis.

## 4. Summary Statistics

| Measure | Result |
|---|---:|
| Recorded viewing sessions | 10,000 |
| Distinct output rows after duplicate consolidation | 9,995 |
| Total viewing time | 91,380 minutes |
| Total viewing time in hours | Approximately 1,523 hours |
| Average session duration | 9.14 minutes |
| Distinct observed `UserID0` values | 4,386 |
| Observed IDs with one session | 2,247 (51.2%) |
| Observed IDs with two or more sessions | 2,139 (48.8%) |

**Viewing sessions by month:**

| Month | Sessions |
|---|---:|
| January | 2,199 |
| February | 2,980 |
| March | 4,816 |
| April* | 5 |

*April represents only five sessions dated 1 April in South African time. It is not a full-month comparison.*

**Viewing by time of day:**

| Period | Sessions |
|---|---:|
| Afternoon | 3,086 |
| Evening | 2,545 |
| Morning | 2,361 |
| Night | 2,008 |

**Top channels by total viewing time:**

| Channel | Viewing time |
|---|---:|
| ICC Cricket World Cup 2011 | 24,728 minutes |
| SuperSport Live Events | 18,815 minutes |
| Channel O | 11,565 minutes |
| Trace TV | 11,515 minutes |
| SuperSport Blitz | 5,441 minutes |

## 5. Methodology

1. **Data exploration:** Reviewed both source tables, checked record counts, and examined duplicate and missing-value patterns.
2. **Data cleaning:** Consolidated exact duplicate viewership rows and standardised blank or placeholder profile values. Age values recorded as 0 were treated as Unknown.
3. **Data integration:** Combined viewership records with subscriber profile information using a LEFT JOIN on `viewership.UserID0 = user_profiles.UserID`.
4. **Date and time transformation:** Converted UTC timestamps to South African time and derived viewing date, year, month, weekday, viewing hour, and time-of-day categories.
5. **Duration calculations:** Converted viewing duration into seconds and minutes to calculate total and average watch time.
6. **Consumption analysis:** Compared sessions and viewing time by channel, month, weekday, time of day, age group, gender, race, and province.
7. **Visualisation and reporting:** Used Excel pivot tables and charts, a dashboard, and a PowerPoint presentation to communicate the findings and recommended initiatives.

## 6. Key Insights

- **Viewing activity increased sharply in March:** March accounted for 48.2% of all sessions and 55.1% of total viewing time in the extract. The available data does not identify the programme, event, or campaign responsible for the increase.
- **Monday is the lowest-consumption day:** Monday recorded 957 sessions, approximately 33% below the seven-day daily average of 1,429 sessions.
- **Afternoon is the strongest daypart:** The afternoon accounted for 3,086 sessions (30.9%) and 35.9% of total viewing time.
- **Sports content is a major viewing anchor:** The two leading sports feeds contributed 47.6% of recorded viewing time. Channel O and Trace TV together contributed a further 25.3%.
- **A large share of observed IDs appears only once:** 51.2% of observed `UserID0` values had one recorded session in the sample. This is a repeat-use signal, not a subscriber churn or retention rate.
- **Viewing is concentrated in the 25–44 age bands:** These age groups accounted for 67.8% of recorded sessions. Gauteng and Western Cape together accounted for 55.0% of sessions with province information.
- **The data has important limitations:** The extract is historical, some profile fields are incomplete, and the two identifier fields do not always match. The data also does not include programme titles, devices, subscription dates, prices, promotion exposure, or cancellations.

## 7. Recommendations

1. **Run a Monday programming pilot:** Test sports highlights and previews, music and local culture, and selected family or short-format content across afternoon and evening slots. Run the test over four Mondays and compare sessions, watch time, average session length, and unique viewers.
2. **Encourage the second viewing session:** Test relevant watch-next suggestions, reminders, and watchlists to help first-time viewers find another programme. Measure the second-session rate and repeat viewing.
3. **Explore mobile access and affordability:** Investigate low-data viewing options and potential mobile network bundles. Test their commercial value before making a wider commitment.
4. **Test referral and local content initiatives:** Pilot referral campaigns and locally relevant content partnerships, tracking registrations, first views, repeat views, and acquisition cost.
5. **Improve data collection and identity matching:** Confirm the canonical subscriber ID and collect programme, device, acquisition source, registration date, subscription, and cancellation information.
6. **Refresh the data before major decisions:** Use recent viewing and subscriber records to validate whether the historical patterns still apply. The current extract cannot establish present-day churn, paid retention, or the causes of viewing changes.

## 8. Project Files

### Input Files

- [BrightTV case study brief (PDF)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Project%20Description%20and%20Raw%20Data/1795007645243_BrightTV_Case_Study.pdf)
- [Viewership source data (Excel)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Project%20Description%20and%20Raw%20Data/1795007637814_Viewership.xlsx)
- [User profiles source data (Excel)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Project%20Description%20and%20Raw%20Data/1795007642206_User_Profiles.xlsx)

### Working Files

- [SQL data processing and analysis code](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Data%20Processing/BrightTV%20SQL%20Code.sql)
- [Cleaned and combined BrightTV dataset (Excel)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Data%20Processing/Bright_TV%20Cleaned%20Data.xlsx)
- [Project planning document (PDF)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Project%20Planning/Project%20Planning%20BrightTV.pdf)
- [Project Gantt chart (Excel)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Project%20Planning/BrightTV_Project_Gantt_Chart.xlsx)
- [Pivot charts and graphs (Excel)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Project%20Presentation/Bright_TV%20Pivot%20Charts%20and%20Graphs.xlsx)

### Output Files

- [BrightTV dashboard (PDF)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Project%20Presentation/BrightTV%20Dashboard.pdf)
- [BrightTV insights presentation (PowerPoint)](https://github.com/MncedisiShandu/BrightLearn-Case-Studies/blob/main/BrightTV%20Case%20Study/Project%20Presentation/BrightTV_Insights.pptx)

## 9. Tools Used

- **Databricks SQL:** Data exploration, cleaning, joining, time conversion, and consumption analysis.
- **Microsoft Excel:** Data review, pivot tables, charts, and supporting analysis.
- **Miro:** Project planning and process mapping.
- **Microsoft PowerPoint:** Presentation of insights, recommendations, and proposed initiatives.

---

## About This Repository

These case studies form part of my developing data analytics portfolio. They demonstrate the application of SQL, data preparation, exploratory analysis, visualisation, and business communication to practical business questions.
