library(TTR)

calculate_statistics <- function(stock_data){
  
  close_prices <- Cl(stock_data)
  
  mean_price <- mean(close_prices)
  
  median_price <- median(close_prices)
  
  sd_price <- sd(close_prices)
  
  mode_price <- names(sort(table(close_prices),
                           decreasing=TRUE))[1]
  
  ma20 <- tail(SMA(close_prices,n=20),1)
  
  list(
    Mean=mean_price,
    Median=median_price,
    Mode=mode_price,
    SD=sd_price,
    MovingAverage=ma20
  )
  
}