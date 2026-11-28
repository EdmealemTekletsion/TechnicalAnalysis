library(quantmod)
library(TTR)

source("load_stocks.R")
source("statistics.R")

stocks <- load_stock_data("portfolio.txt")

for(stock in names(stocks)){
  
  cat("\n")
  cat("Stock:",stock,"\n")
  
  print(head(stocks[[stock]]))
  
  print(calculate_statistics(stocks[[stock]]))
  
}

