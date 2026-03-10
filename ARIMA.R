df

df = df[["Inflasi"]]
df
View(df)

df <- ts(data = df, start = c(2005, 7), frequency = 12)
df

plot(df, main= "Inflasi", xlab= "Time", ylab='Infasi')
acf(df)
pacf(df)

auto.arima(df, trace = TRUE)

model_3 <- arima(df, order = c(4, 1, 2), seasonal = list(order = c(2,0,1), period = 12))
ramalan_3 <- forecast(model_3, h = 6)
ramalan_3

res_3 <- residuals(ramalan_3)
mse_3 <- mean(res_3^2)
mse_3


plot(ramalan_3, main ="ARIMA")
