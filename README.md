# Atlas Manufacturing Intelligence Suite 

**Lead Analyst:** Muhammad Zikriya Tayyab  
**Tools:** PostgreSQL 16, Excel (Power Query/ODBC), R (ARIMA Forecasting)

##  Executive Summary
Designed and deployed an automated cost intelligence system for a manufacturing firm. The solution replaced manual static reporting with a live SQL-to-Excel data pipeline and an R-based predictive model, reducing reporting latency and providing 6-month forward-looking cost projections.

##  Technical Architecture
*   **Phase 1: Data Engineering (SQL):** Built a Star Schema database in PostgreSQL to house 1,000+ production logs with 100% referential integrity.
*   **Phase 2: Strategic Dashboard (Excel):** Established an ODBC live-link to visualize Material Price & Usage Variances (MPV/MUV) with dynamic "What-If" sensitivity analysis.
*   **Phase 3: Predictive Analytics (R):** Implemented an ARIMA time-series model to forecast manufacturing costs with 95% confidence intervals.

##  Project Structure
*   `01_SQL_Database`: Source code for Database Schema and Analytical Views.
*   `03_Excel_Financial_Models`: The interactive Strategic Dashboard file.
*   `04_R_Predictive_Scripts`: The R script used for ARIMA forecasting.
*   `05_Dashboards_and_Reports`: Full documentation and final PDF portfolio.

##  Key Visuals
<img width="1788" height="508" alt="1_Excel_Strategic_Dashboard" src="https://github.com/user-attachments/assets/21f4a1bc-7d49-4a76-9763-13cce0e56fa6" />
<img width="600" height="375" alt="2_R_Forecast_Model" src="https://github.com/user-attachments/assets/40df66c0-d622-4182-a576-41c365a73884" />
<img width="1320" height="723" alt="3_SQL_Variance_Logic" src="https://github.com/user-attachments/assets/73863867-00a2-48af-8c1f-23ce705f0277" />
