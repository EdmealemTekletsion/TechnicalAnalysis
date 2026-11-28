library(quantmod)

load_stock_data <- function(file_name){
  
  symbols <- readLines(file_name)
  
  stock_list <- list()
  
  for(sym in symbols){
    
    stock_list[[sym]] <- getSymbols(
      sym,
      src="yahoo",
      auto.assign=FALSE
    )
    
  }
  
  return(stock_list)
  
}