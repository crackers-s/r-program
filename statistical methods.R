x_vector <- seq(44,55,by = 1)
log(x_vector)
exp(x_vector) # e^n
sqrt(x_vector) # 2^n

cars #built in dataset
dim(cars)
cars$speed
cars$distance

dt <- cars
length(dt) #no of columns
length(dt[,1]) #no of rows
mean(dt$speed) # x <- dt$speed, mean(x)
median(dt$speed)
sd(dt$speed)

#z-score (standard deviation):
speed <- dt$speed
head(scale(speed))

#quantile:
quantile(speed)
summary(speed)


