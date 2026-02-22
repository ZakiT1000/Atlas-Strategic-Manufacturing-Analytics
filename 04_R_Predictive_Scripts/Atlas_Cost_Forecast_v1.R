# ========================================================
# PROJECT: ATLAS MANUFACTURING INTELLIGENCE SUITE
# PHASE 3: PREDICTIVE COST FORECASTING (ARIMA MODEL)
# DEVELOPER: ZIKRIYA TAYYAB
# ========================================================

# 1. INSTALL AND LOAD LIBRARIES
# We check if packages are installed; if not, we install them.
packages <- c("tidyverse", "forecast", "lubridate", "scales")

install_if_missing <- function(p) {
  if (!require(p, character.only = TRUE)) {
    install.packages(p, dependencies = TRUE)
    library(p, character.only = TRUE)
  }
}

lapply(packages, install_if_missing)

print("PHASE 3: LIBRARIES LOADED SUCCESSFULLY")

# 2. LOAD DATA
# We are reading the raw production logs created in Phase 1
# IMPORTANT: Ensure the path points to your actual CSV location
data_path <- "../02_Mock_Data_CSVs/fact_production.csv"

# Read the CSV
df_raw <- read.csv(data_path)

# Convert Date column to proper Date Format
df_raw$prod_date <- as.Date(df_raw$prod_date)

# Preview the data
head(df_raw)
print("DATA LOADED: CHECK CONSOLE FOR PREVIEW")

# 3. DATA TRANSFORMATION
# We aggregate daily production costs into Monthly Totals for cleaner forecasting
df_monthly <- df_raw %>%
  mutate(month = floor_date(prod_date, "month")) %>%
  group_by(month) %>%
  summarise(total_cost = sum(actual_price * actual_material_qty))

# 4. VISUALIZE HISTORICAL TREND
ggplot(df_monthly, aes(x = month, y = total_cost)) +
  geom_line(color = "#2c3e50", size = 1) +
  geom_point(color = "#e74c3c") +
  scale_y_continuous(labels = dollar_format(prefix = "PKR ")) +
  labs(title = "Historical Production Cost Trend",
       subtitle = "Aggregated Monthly Material Cost",
       x = "Date", y = "Total Cost") +
  theme_minimal()

# ========================================================
# PHASE 3.5: THE FORECASTING ENGINE
# ========================================================

# 5. CONVERT TO TIME SERIES OBJECT
# We tell R that this data starts in Jan 2023 and has a frequency of 12 (Monthly)
ts_cost <- ts(df_monthly$total_cost, start = c(2023, 1), frequency = 12)

# 6. TRAIN THE ARIMA MODEL
# auto.arima() automatically finds the best fit parameters (p,d,q)
fit_arima <- auto.arima(ts_cost)

# Print the model details to the console
print(summary(fit_arima))

# 7. GENERATE THE FORECAST (Next 6 Months)
forecast_result <- forecast(fit_arima, h = 6)

# 8. VISUALIZE THE FUTURE
# We plot the history (Black) and the Forecast (Blue) with 80% & 95% confidence intervals
autoplot(forecast_result) +
  labs(title = "Strategic Cost Forecast: Next 6 Months",
       subtitle = "ARIMA Model Projection with 95% Confidence Intervals",
       x = "Timeline", 
       y = "Projected Monthly Cost (PKR)") +
  scale_y_continuous(labels = scales::dollar_format(prefix = "PKR ")) +
  theme_minimal() +
  theme(plot.title = element_text(face = "bold", size = 14))

print("PHASE 3 COMPLETE: FORECAST GENERATED")